#!/usr/bin/perl

use strict;
use warnings;

local $/ = undef;
my $text;
my $file = shift @ARGV or die "Usage: $0 filename\n";
open my $fh, '<', $file or die "Could not open file '$file': $!";
$text = <$fh>;

# body open tag contains a single space for some reason
$text =~ m/<BODY\s*>(.+)<\/BODY>/si;
my $body_content = $1;
$body_content =~ s/<br><hr>.+$//sgi;
print $body_content if defined $body_content;
