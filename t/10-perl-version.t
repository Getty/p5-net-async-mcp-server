#!/usr/bin/env perl
use strict;
use warnings;

use FindBin;
use Test2::V0;

subtest 'runtime Perl requirement' => sub {
    my @requires;

    {
        no warnings qw( redefine once );
        local *main::requires = sub {
            push @requires, [@_];
            return 1;
        };
        local *main::on = sub { 1 };

        my $loaded = do $FindBin::Bin.'/../cpanfile';
        ok($loaded, 'cpanfile loads');
    }

    is(
        $requires[0],
        ['perl', '5.036'],
        'first runtime prerequisite declares the canonical Perl minimum',
    );
};

done_testing;
