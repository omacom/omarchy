# /etc/pam.d/system-auth is upstream-owned and the changes are insertions, not
# a full-file override, so they stay scripted.
# Do not pass `silent` on preauth: when faillock has locked the account,
# pam_faillock must be able to say so through system-auth consumers such as
# sudo. The separate lock-screen PAM/UI path is not changed here (#13185).
sed -i 's|^\(auth\s\+required\s\+pam_faillock.so\)\s\+preauth.*$|\1 preauth deny=10 unlock_time=120|' \
           /etc/pam.d/system-auth
sed -i 's|^\(auth\s\+\[default=die\]\s\+pam_faillock.so\)\s\+authfail.*$|\1 authfail deny=10 unlock_time=120|' \
           /etc/pam.d/system-auth
