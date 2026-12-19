Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692333;
	b=g/jp71MU7rxIQEa+twHTyfiqwABiO7VqnZbhP9X9hs25H3dN56fwt2AJ5QpZPjZI4yV7
	 4/PBzDY5IbxmlRgSnGkrx5qb3HgUSoSv3LZeOfKjF7s7qAqWorQo+2DKY3F/YdanKTpTQ
	 8n8RoPCsTo2GDPEkHMq6bP54yAzexfNpuvUzzvnnOCHzPJIPaP9iWpzwY7aZ4ahD4UZke
	 fMlffHTggymgJaUkUMz0F//S0J92WZJwgYw9K7qZmVlQj40e53VX42HCZ9nyVoOvu/eWq
	 BAAgEAqzDe1W2O1C+daW3F//CcYfcollsVg91qd0qRn2KzJ4rsUsru2f6VjvFokcNEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692333;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jQHyv1KecRJHAKzF/Ran/FpqtouAtXobkCcZIGtIvn8=;
	b=lk0uM6eGwi22ztYW/4Jpon009fotgaMeki9M0JsDu59tLdnpDa29thOAcm7VvShD3Hhd
	 Jf3RMV6YVxkN/ewTUI8B53V7Y061C8Jn9f3T4YZ+Vvm1mumsQg9haBfWNHJ8594sCZWAX
	 6eM327+pFvDkVmcxDOShalgPGITQTkDZVUPJwlJgpa9Ame9CWUT2r0oMXMo1JexTO7l4P
	 4FkOnJPTE3nFjODJpCa/dFfzQbkf685WGYKZCxdcvMK+dJHnDJSB7jz9g5LQ0AkPirIwM
	 3g7EHJvX/jvn3De4hR7aIi651wVO+UQACUfajZjYKP5R7zXnE7nSVENy+RXoaM9fYxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWRLUS8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2213A606A32F
	for <linux-nfs@vger.kernel.org>; Sat, 19 Dec 2026 14:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWRLUS8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 563541F000D9;
	Sat, 19 Dec 2026 14:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692332;
	bh=jQHyv1KecRJHAKzF/Ran/FpqtouAtXobkCcZIGtIvn8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oWRLUS8A5AabHP+vKOJoic3a7PyxXc1I62BAf0HJM/AGePbRF4Nuexw/pxCRTy/59
	 R+LYs7EP59DIkvaKjJkrFI4WBB9yY+PhHItFTE6EEsJntWbp4xoVmboFsS9DJeLGpM
	 KSIRXr1rl7PhUcJO2Cse45xMQcLRa5wdm4mwHpQQLTTd/43ORCdbBMh4k3pgkINjcB
	 mZQvZKlsPjAWtS4VIQ/Pyh33pdJa4eG13WJseVsXZAo2yVSAeGijcrtryteoPyAWRz
	 bXU6erQa88h2hAX2ET+ubIyDNWvLh9UlB1bobc/JP0+M+HQUaUozv0FrE0Qq9GVWcr
	 g4UHsU3/iKwkQ==
Date: Sat, 19 Dec 2026 22:58:48 +0800
From: Zorro Lang <zlang@kernel.org>
To: Chuck Lever <cel@kernel.org>
Cc: linux-nfs@vger.kernel.org
Subject: Re: [Possible Bug] NFSv4 20+ min client recovery stall after
 server-side exportfs -u
Message-ID: <ayaYVlwRROTT4Hac@zlang-mailbox>
Mail-Followup-To: Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org
References: <ax5zKS6O7HHO6mLH@zlang-mailbox>
 <a3232380-e06d-4573-a61c-1f9fb8ab89a8@slotpi15m67>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a3232380-e06d-4573-a61c-1f9fb8ab89a8@slotpi15m67>

On Fri, Dec 18, 2026 at 11:27:30AM -0500, Chuck Lever wrote:
> Hi Zorro, thanks for the detailed report.
> 
> On Sun, Dec 13, 2026, at 9:46 PM +0800, Zorro Lang wrote:
> > When an NFS export is removed (exportfs -u) and re-created while the
> > client keeps another mount of the same server alive, the server sets
> > SEQ4_STATUS_ADMIN_STATE_REVOKED (0x20) for the affected state.  The
> > client's state manager then enters a recovery retry storm
> 
> NFSD sets that flag in every SEQUENCE reply until the client has sent
> FREE_STATEID for each revoked stateid. Each time the NFS client sees
> the flag, it schedules another state recovery pass, and opens wait for
> the state manager to finish.
> 
> My guess is that the NFS client has forgotten one of the revoked
> stateids.
> 
> 
> > 6. Server side stays healthy throughout: nfsd threads idle in svc_recv,
> >    /proc/fs/nfsd/filecache drained (lru entries 0), no XFS errors,
> >    xfs log head/tail normal.  The stall is purely client-side.
> 
> Could you collect the following on the server, as root, a few times
> during a stall and once after the stall ends?
> 
>   # grep admin-revoked /proc/fs/nfsd/clients/*/info
>   # cat /proc/fs/nfsd/clients/*/states
> 
> A network capture of a run that stalls would also help. Please start
> the capture before the client unmounts the scratch export, and
> capture full packets:
> 
>   # tcpdump -i lo -s 0 -w /tmp/generic-672.pcap port 2049
> 
> I'd like to see whether a CLOSE or DELEGRETURN compound fails with
> NFS4ERR_STALE around the time of the "exportfs -u". The first few
> minutes of the stall are enough.

Hi Chuck,

Thanks for the detailed reply!

I re-ran the reproducer on 7.4.0-rc7-mainline and collected the data
you asked for. It still reproduces (2 out of 2 runs). On rc7, instead
of one long hang, it shows up as a series of shorter D-state waves
[7] -- 3 waves in run 1 (6m / 6m / 25m, passed in 2334s) and 7 waves
in run 2 (1.5-10.5m each, passed in 2477s). The client-side stacks
are the same as before [6].

The captures match what you described. NFSD sets ADMIN_STATE_REVOKED
(0x20) on every SEQUENCE reply from the first post-remount reply to
the end of the run: 331,175 replies in run 2, 332,067 in run 1 [4a].
It never clears because the client sends zero FREE_STATEIDs over the
entire 40-minute run [4b]. In fact, the revoked stateid
(...0d000000) never shows up in a single TEST_STATEID request either
[4e]. The client seems to drop it locally on the ESTALE close and
never touches it again, just as you suspected.

On the server side, /proc/fs/nfsd/clients/*/info and states show that
same single admin-revoked stateid throughout the whole run (outputs
during and after the stall are in [1] and [2]):

    admin-revoked states: 1  (every 30s sample: 82 in run 2, 77 in run 1)

    - 0x00000001f61d266b5ec889480d000000: { type: open, access: --,
          deny: --, owner: "open id:\x00...\x00K...", admin-revoked }

After teardown the count bumps to 8 (run 2) / 3 (run 1).

You were also right about CLOSE hitting NFS4ERR_STALE. The first
CLOSE compound after the re-export (SEQUENCE+PUTFH+GETATTR+CLOSE)
aborts at PUTFH with NFS4ERR_STALE, so GETATTR and CLOSE never run
and the reply only contains the SEQUENCE and PUTFH statuses. Matching
by XID confirms this in both runs [4c]: request at t=34.6871s (run 2)
/ t=35.3718s (run 1), reply 1.5-2.3ms later. The client logs
nfs4_close with error=-116 (ESTALE) right when that reply comes back
[5a]. Subsequent closes ~0.7s later all return status 0, and
DELEGRETURN never fails.

During the stall, the wire shows steady error churn every minute [4d]:

  * TEST_STATEID -> NFS4ERR_BAD_STATEID (10025): 441x (run 2) / 543x
    (run 1). None of these are for the revoked stateid; they are for
    the short-lived file2 open stateids that the server has already
    dropped [4e].
  * CLOSE -> NFS4ERR_OLD_STATEID (10024): 80x (run 2) / 101x (run 1),
    likely just closes racing with concurrent opens on the same files
    during the churn.

Meanwhile, fresh OPENs keep succeeding on the wire the whole time
(43,929 in run 2, 43,651 in run 1), so the wedged xfs_io processes
are just stuck in client-side waits. From ftrace, we see 70,919
nfs41_handle_some_state_revoked events (every SEQUENCE reply kicks
off revocation handling again [5b]), 25,125 nfs4_open_expired events,
and zero nfs4_open_reclaim after the initial trigger. Each stall wave
unblocks right after a handle_some_state_revoked pass, even though
the 0x20 flag never clears [5c].

Finally, at unmount, DESTROY_CLIENTID fails 10 times per run with
NFS4ERR_CLIENTID_BUSY (10074) [5d], since the unfreed admin-revoked
state is still hanging off the clientid. That also explains why run
1's client entry (with 3 admin-revoked states) was still sitting in
/proc/fs/nfsd/clients/ when run 2 started.

Looking at what we've found so far, I think I might be able to try
fixing this, if you don't mind.

Thanks,
Zorro

[1] # grep admin-revoked /proc/fs/nfsd/clients/*/info

Full info file, captured live during the stall (run 1):

    clientid: 0x4889c85e6b261df6
    address: "127.0.0.1:996"
    status: confirmed
    seconds from last renew: 0
    name: "Linux NFSv4.2 bogon"
    minor version: 2
    Implementation domain: "kernel.org"
    Implementation name: "Linux 7.4.0-rc7-mainline #2 SMP PREEMPT_DYNAMIC
        Mon Dec 14 17:14:47 CST 2026 x86_64"
    Implementation time: [0, 0]
    callback state: UP
    callback address: "127.0.0.1:0"
    admin-revoked states: 1
    session slots: 64
    session target slots: 64

Every 30s sample during the stall looks the same (82 samples in run 2,
77 in run 1), e.g.:

    === 2026-12-19_14:25:07 during ===
    /proc/fs/nfsd/clients/3/info:admin-revoked states: 1

Once after the run ends:

    === 2026-12-19_15:00:03 after-run ===
    /proc/fs/nfsd/clients/3/info:admin-revoked states: 3

[2] # cat /proc/fs/nfsd/clients/*/states

During the stall (run 1, 14:25:07) - note the one admin-revoked open
state carries no superblock and no filename, unlike the live states
of the re-mounted scratch:

    # /proc/fs/nfsd/clients/3/states
- 0x00000001f61d266b5ec8894801000000: { type: deleg, access: r,
        superblock: "08:10:130", filename: "/nfs-export" }
- 0x00000001f61d266b5ec889480d000000: { type: open, access: --,
        deny: --, owner: "open id:\x00\x00\x00K...\x00Q3\x0d\xe8",
        admin-revoked }
- 0x00000007f61d266b5ec8894812000000: { type: open, access: r-,
        deny: --, superblock: "08:21:33685634", filename:
        "test-672/file1", owner: "open id:\x00...J...\x0e8b8\xff" }
- 0x00000001f61d266b5ec889483b000000: { type: deleg, access: r,
        superblock: "08:21:130", filename: "/nfs-export" }
- 0x00000001f61d266b5ec889483c000000: { type: deleg, access: r,
        superblock: "08:21:33685633", filename: "nfs-export/test-672" }
- 0x00000001f61d266b5ec889483f000000: { type: open, access: rw,
        deny: --, superblock: "08:21:33685635", filename:
        "test-672/file2", owner: "open id:\x00...J...\x15\xe6\x81uC" }
- 0x00000001f61d266b5ec8894841000000: { type: deleg, access: ra,
        superblock: "08:21:33685634", filename: "test-672/file1" }
- 0x00000017f61d266b5ec88948a4120000: { type: open, access: rw,
        deny: --, superblock: "08:21:33685635", filename:
        "test-672/file2", owner: "open id:\x00...\x8c...6\xb7\x16E\xc3" }

(The file2 open states keep accumulating fresh stateids throughout
the stall.)

After the run ends (run 1) - the remaining open states are all
admin-revoked now, stripped the same way:

    # /proc/fs/nfsd/clients/3/states
- 0x00000001f61d266b5ec889480d000000: { type: open, access: --,
        deny: --, owner: "open id:\x00...K...", admin-revoked }
- 0x00000007f61d266b5ec8894812000000: { type: open, access: --,
        deny: --, owner: "open id:\x00...J...\x0e8b8\xff", admin-revoked }
- 0x00000001f61d266b5ec889483f000000: { type: open, access: --,
        deny: --, owner: "open id:\x00...J...\x15\xe6\x81uC", admin-revoked }

[3] dmesg around the cycle mount (the exportfs -u moment), run 1:

    [Sat Dec 19 14:21:21 2026] XFS (sdc1): Unmounting Filesystem
        9fd9fe8d-741d-4aa7-bc24-28460c62470a
    [Sat Dec 19 14:21:21 2026] XFS (sdc1): Mounting V5 Filesystem
        9fd9fe8d-741d-4aa7-bc24-28460c62470a
    [Sat Dec 19 14:21:21 2026] XFS (sdc1): Ending clean mount

[4] tshark extracts from the lo:2049 full-packet captures
    (t = seconds from capture start; capture starts before the check,
     so the unmount in [3] sits at t~17-25s)

4a. SEQUENCE replies carrying ADMIN_STATE_REVOKED (0x20):

    run 2: count=331175  first=34.688576  last=2465.278782
    run 1: count=332067  first=35.374100  last=2323.932280

    (the first flagged reply is the [4c] ESTALE reply, in both runs)

4b. FREE_STATEID operations (opcode 45) in the whole run:

    run 2: 0     run 1: 0

4c. The close compound that fails with NFS4ERR_STALE at the trigger,
    XID-matched request/reply (run 2; run 1 in parentheses):

    request  t=34.687066000  xid=0xfd8824c7  ops=53,22,9,4
             (run 1: t=35.371834000  xid=0x36334044  ops=53,22,9,4)
    reply    t=34.688576000  xid=0xfd8824c7  ops=53,22  status=70,0,70
             (run 1: t=35.374100000  xid=0x36334044  ops=53,22
              status=70,0,70)

    SEQUENCE succeeds (with the first 0x20 flag), PUTFH fails with
    NFS4ERR_STALE, the compound aborts, and GETATTR/CLOSE never run.
    This is the only NFS4ERR_STALE reply in the whole run.

    Subsequent closes ~0.7s later succeed:

    35.357203000  53,22,9,4
    35.357260000  53,22,9,4   0,0,0,0,0
    35.359586000  53,22,9,4
    35.359634000  53,22,9,4   0,0,0,0,0
    40.456839000  53,22,9,4
    40.456902000  53,22,9,4   0,0,0,0,0

4d. All non-zero NFS statuses in the whole run (packet counts, ops,
    status):

    run 2:                        run 1:
      441  53,55        10025      543  53,55        10025
          TEST_STATEID -> BAD_STATEID
       80  53,22,9,4    10024      101  53,22,9,4    10024
          CLOSE -> OLD_STATEID
       10  57           10074       10  57           10074
          DESTROY_CLIENTID -> CLIENTID_BUSY
        5  53,22,15        2         5  53,22,15        2
          LOOKUP -> NOENT
        1  53,22          70         1  53,22          70
          PUTFH -> STALE (the [4c] reply)
                                      1  53,55        10008
          TEST_STATEID -> DELAY

    (A failed op's status also appears as the compound status, so
    field-level counts are double the packet counts.)

    Successful OPEN (op 18) replies: 43929 (run 2) / 43651 (run 1),
    in every minute of the run.

4e. What the TEST_STATEIDs carry (run 1; run 2 analogous):

    The admin-revoked stateid f61d266b5ec889480d000000 appears in
    zero TEST_STATEID requests in the whole run. The tested stateids
    are the client's live delegation states and its churning open
    states - the delegation stateids are tested ~45,000 times each:

      45185  seqid=1  f61d266b5ec8894801000000  (deleg /nfs-export)
      45131  seqid=1  f61d266b5ec889483b000000  (deleg /nfs-export)
      45130  seqid=1  f61d266b5ec889483c000000  (deleg test-672)
      45126  seqid=1  f61d266b5ec8894841000000  (deleg file1)

    while the BAD_STATEID replies answer tests of dead open
    stateids, e.g. (reply -> stateid in the matching request):

      reply t=52.4s -> stateid seqid=15 f61d266b5ec8894817000000
      reply t=75.3s -> stateid seqid=7  f61d266b5ec8894884000000
      reply t=94.3s -> stateid seqid=6  f61d266b5ec88948a1050000

[5] ftrace excerpts (trace-1/2; this build prints SUNRPC/NFSD dprintk
    to the ftrace buffer, rpc_debug=0x7fff as in the original report)

5a. The nfs4_close tracepoint fires as the ESTALE reply to the [4c]
    close compound arrives (run 2, ts=3478.627, i.e. the reply at
    pcap t=34.6886s):

       kworker/u17:0-94489 [000] .l... 3478.627410: nfs4_close:
           error=-116 (ESTALE) fmode=closed fileid=00:4c:33685635
           fhandle=0xf268fa57 openstateid=1:0x69979735
       kworker/u17:0-94489 [000] .l... 3478.627413: nfs4_close_done:
           nfs4_close_done: ret = 0

5b. Every SEQUENCE reply re-triggers the revocation handling:

       127.0.0.1-manag-26290 [003] ..... 1509.028033:
           nfs41_handle_sequence_flag_errors:
           nfs41_handle_sequence_flag_errors: "localhost"
           (client ID f61d266b5ec88948) flags=0x00000020
       ...
       kworker/u20:3-89 [003] ..... 1509.030909:
           nfs41_handle_sequence_flag_errors:
           nfs41_handle_some_state_revoked: state revoked on server
           localhost
       ...
       127.0.0.1-manag-27746 [001] ..... 1542.813534:
           nfs4_sequence_done: error=0 (OK) session=0x259100e1
           slot_nr=0 seq_nr=82360 highest_slotid=63
           target_highest_slotid=63
           status_flags=0x20 (ADMIN_STATE_REVOKED)

5c. A wave clearing (run 1, ts=1879.49): the wedged xfs_io proceeds
    through permission checks into fresh OPENs right after the
    revocation handling, flag still set:

       kworker/u19:2-107 [002] ..... 1879.489848: nfs4_sequence_done:
           error=0 (OK) session=0x259100e1 slot_nr=0 seq_nr=123789
           highest_slotid=63 target_highest_slotid=63
           status_flags=0x20 (ADMIN_STATE_REVOKED)
       kworker/u19:2-107 [002] ..... 1879.489849:
           nfs41_handle_sequence_flag_errors:
           nfs41_handle_sequence_flag_errors: "localhost"
           (client ID f61d266b5ec88948) flags=0x00000020
       kworker/u19:2-107 [002] ..... 1879.489887:
           nfs41_handle_sequence_flag_errors:
           nfs41_handle_some_state_revoked: state revoked on server
           localhost
          xfs_io-41227   [003] ..... 1879.490613: nfs_permission: NFS:
           permission(0:74/130), mask=0x81, res=0
          xfs_io-41227   [003] ..... 1879.490616: nfs_permission: NFS:
           permission(0:74/33685633), mask=0x81, res=0
          xfs_io-41227   [003] ..... 1879.490618: nfs4_file_open: NFS:
           open file(test-672/file2)

    ftrace counts over the whole run 2: nfs41_handle_some_state_revoked
    70919, nfs4_open_expired 25125, nfs4_open_reclaim 0, nfs4_close 12942.

5d. Teardown, run 1 - the unmount retries DESTROY_CLIENTID 10x in
    each run, always CLIENTID_BUSY:

     umount.nfs4-94379 [001] ..... 3382.028217: nfs4_destroy_clientid:
         NFS: Got error -10074 from the server localhost on
         DESTROY_CLIENTID.
     umount.nfs4-94379 [001] ..... 3383.153202: nfs4_destroy_clientid:
         NFS: Got error -10074 from the server localhost on
         DESTROY_CLIENTID.
     umount.nfs4-94379 [003] ..... 3384.378896: nfs4_destroy_clientid:
         NFS: Got error -10074 from the server localhost on
         DESTROY_CLIENTID.
     ...

[6] /proc/pid/stack of the wedged xfs_io, captured live during
    run 2's stall (identical to the original report):

    pid 111904 wchan=update_open_stateid
    [<0>] update_open_stateid+0x601/0x6f0 [nfsv4]
    [<0>] _nfs4_opendata_to_nfs4_state+0xfb/0x240 [nfsv4]
    [<0>] nfs4_do_open+0x427/0xec0 [nfsv4]
    [<0>] nfs4_atomic_open+0x156/0x180 [nfsv4]
    [<0>] nfs4_file_open+0x1a4/0x2f0 [nfsv4]
    [<0>] do_dentry_open+0x123/0x470
    [<0>] vfs_open_consume+0x3f/0x100
    [<0>] path_openat+0x48f/0xb90
    [<0>] do_file_open+0x117/0x1d0
    [<0>] do_sys_openat2+0xa5/0xe0
    [<0>] __x64_sys_openat+0x61/0xa0
    [<0>] do_syscall_64+0xc1/0x540

    pid 111906 wchan=nfs_wait_bit_killable
    [<0>] nfs_wait_bit_killable+0x1f/0xa0 [nfs]
    [<0>] nfs4_wait_clnt_recover+0x60/0x90 [nfsv4]
    [<0>] nfs4_client_recover_expired_lease+0x1b/0x60 [nfsv4]
    [<0>] nfs4_do_open+0x171/0xec0 [nfsv4]
    [<0>] nfs4_atomic_open+0x156/0x180 [nfsv4]
    [<0>] nfs4_file_open+0x1a4/0x2f0 [nfsv4]
    [<0>] do_dentry_open+0x123/0x470
    [<0>] vfs_open_consume+0x3f/0x100
    [<0>] path_openat+0x48f/0xb90
    [<0>] do_file_open+0x117/0x1d0
    [<0>] do_sys_openat2+0xa5/0xe0
    [<0>] __x64_sys_openat+0x61/0xa0
    [<0>] do_syscall_64+0xc1/0x540

[7] D-state wave timelines (xfs_io processes, 15s polling):

    run 2:  15:01:40-15:03:11 (1m31s)   15:03:26-15:13:15 (9m49s)
            15:13:30-15:17:01 (3m31s)   15:17:16-15:23:18 (6m02s)
            15:23:33-15:25:18 (1m45s)   15:25:33-15:36:07 (10m34s)
            15:36:22-15:42:09 (5m47s)
    run 1:  14:21:52-14:27:38 (5m46s)   14:27:53-14:33:55 (6m02s)
            14:34:10-~14:59:xx (~25m; ends inside the last 15s poll
            window before the run finished)

    check output, verbatim:
        run 1:  generic/672  18s ...  2334s  / Passed all 1 tests
        run 2:  generic/672  2334s ...  2477s  / Passed all 1 tests

> 
> 
> -- 
> Chuck Lever
