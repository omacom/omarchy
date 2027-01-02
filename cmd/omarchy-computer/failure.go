package main

import (
	"errors"
	"fmt"
)

// failure is one the caller can read: the message says what went wrong, and code is the exit status.
type failure struct {
	message string
	details object
	code    int
	pressed bool   // the press may have gone through all the same
	partly  string // what of a sequence was done before it
	// Of a pilot's step: not done because it was before or they spoke, so nothing is missing for it, or the person said no to it, which ends
	// the task rather than inviting another way to it.
	repeated, declined bool
}

type object = map[string]any

func (f *failure) Error() string { return f.message }

func fail(format string, args ...any) *failure {
	return &failure{message: fmt.Sprintf(format, args...), code: 1}
}

// usage is of a command that was not given as it should be.
func usage(format string, args ...any) *failure {
	return &failure{message: fmt.Sprintf(format, args...), code: 2}
}

// notFound is where nothing matched, or more than one thing did: details["candidates"] lists them.
func notFound(format string, args ...any) *failure {
	return &failure{message: fmt.Sprintf(format, args...), code: 3}
}

func (f *failure) with(details object) *failure {
	if f.details == nil {
		f.details = object{}
	}
	for key, value := range details {
		f.details[key] = value
	}
	return f
}

func repeated(format string, args ...any) *failure {
	f := fail(format, args...)
	f.repeated = true
	return f
}

func declined(format string, args ...any) *failure {
	f := fail(format, args...)
	f.declined = true
	return f
}

// failed is an error as one of these, whatever it was.
func failed(err error) *failure {
	var f *failure
	if !errors.As(err, &f) {
		f = fail("%v", err)
	}
	return f
}
