package atspi

import "strings"

// The names of the roles by their numbers, as libatspi has them. Apps are asked for the number, since the same role has
// different names in different toolkits: Chromium's statusbar is GTK's status bar.
var roleNames = strings.Split("invalid,accelerator label,alert,animation,arrow,calendar,canvas,check box,check menu item,color chooser,column"+
	" header,combo box,date editor,desktop icon,desktop frame,dial,dialog,directory pane,drawing area,file chooser,"+
	"filler,focus traversable,font chooser,frame,glass pane,html container,icon,image,internal frame,label,layered "+
	"pane,list,list item,menu,menu bar,menu item,option pane,page tab,page tab list,panel,password text,popup menu,"+
	"progress bar,button,radio button,radio menu item,root pane,row header,scroll bar,scroll pane,separator,slider,"+
	"spin button,split pane,status bar,table,table cell,table column header,table row header,tearoff menu item,term"+
	"inal,text,toggle button,tool bar,tool tip,tree,tree table,unknown,viewport,window,extended,header,footer,parag"+
	"raph,ruler,application,autocomplete,editbar,embedded,entry,chart,caption,document frame,heading,page,section,r"+
	"edundant object,form,link,input method window,table row,tree item,document spreadsheet,document presentation,d"+
	"ocument text,document web,document email,comment,list box,grouping,image map,notification,info bar,level bar,t"+
	"itle bar,block quote,audio,video,definition,article,landmark,log,marquee,math,rating,timer,static,math fractio"+
	"n,math root,subscript,superscript,description list,description term,description value,footnote,content deletio"+
	"n,content insertion,mark,suggestion,push button menu,switch", ",")

const extended = 70 // a role with no number of its own, whose name the app has to be asked for
