Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180192;
	b=WNGEGkIBbQcw0juIeEAbzj5yDCEDdHMCb0hX8jfltL4VBX5B0nFc1BGmr3wzIPc2exUT
	 Jw7lrod8oSmoKmiIhF6jr9m2NsO7LhxposB9qP8/fDqfyQK2G7iws76FPGvpxTVxyimk1
	 2/PtiP4bGwjFlHnLlolDfqHpIX3Jfww5+RwkNh/aQWQ2mtKWmTfcpx4mGBO+fN1NMZrNu
	 hoe089vOis7pZS4+NZ9Awm82hHFXxtjAMoWLQ/eToHCcgLRrNyqOFMhPeHLCNJIXgbQvj
	 485pmVvJxxo3AMk32hVObzJKOtmpgKF3CCq5nOqvcokYPZpJNO8MoMOjtFGlzZDdM/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180192;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:
	 Mail-Followup-To:MIME-Version:Content-Type:Content-Disposition;
	bh=BFaTKLOKJiLWfzSWjlo0XjFxvKWlwddZ2I8dtisbbMU=;
	b=CCYFY7ToCp20lze132hw5R98tXKa7xhSiFELggMhQnGpb8mXSG0pHav65zEPMMoucdCZ
	 BbQmMFsE58cwXncAnQGYLgCh7LlHXtr4Dd2HH87pmsAFD/u5toGkKBYqVeWzgQLDH6vJ3
	 X3OWlc05uin3mTwWF6kUqPrHCoYdP3lgdbTh1FlncKb/WXXNXYeyWOjck4RvTIzoG0C8V
	 VU+2tm/SMpzVpxibib4/FLE1JhnW8zZQX9bvABCEx1gz1Pacx67wpz7hbV6D/sHHMfEXB
	 R97fbNtHoScatNXoqrHBoBvs+LgyBRg9yvjaF8tNBMfVgc7waHYqwV59tG7t3qzIx/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAVDcI6v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C768606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 16:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAVDcI6v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F31C1F01562
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 16:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180191;
	bh=BFaTKLOKJiLWfzSWjlo0XjFxvKWlwddZ2I8dtisbbMU=;
	h=Date:From:To:Subject;
	b=lAVDcI6vGxH+0ebWFbxYv5o/X2CQ7EejyAbbWcJgGEv2sf9O7Q7dFdV/bMUtax6M3
	 Czd7UXnGECGD+zl4hKueqgeoZ1VX7Rr+/ZiYkR/l+r/UzAvonaf/CEx09PQZCIq6v+
	 Ka0vHocQcCt+OMZA3o/pLGFtoVm5vrRlAHx0uaApyVj7S0zn3fvtZY02rnyHWUZiH9
	 e0PbgZeeJZNw+ZO1/ueRt1sQdqECvduRjXfMJinNnVJ9JVcPtL7HmkpjlffZ/fbgCt
	 Z4Qs+fdTt2g6cn+YRoFhHMGLUagFj6lSvKEHC6qyqzpXUv8WKW2eqt8m0j6+RjLF57
	 fktjeza76z0Rw==
Date: Mon, 14 Dec 2026 00:43:04 +0800
From: Zorro Lang <zlang@kernel.org>
To: linux-nfs@vger.kernel.org
Subject: [BUG] NFSv4.2 delegated timestamps: explicit utimensat() times
 silently lost via FATTR4_TIME_DELEG_* on unmount
Message-ID: <ax67vIXN5bMM6c6y@zlang-mailbox>
Mail-Followup-To: linux-nfs@vger.kernel.org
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

Hi,

I've been hitting intermittent failures on fstests generic/258 over
NFSv4.2 and traced it down to how the client handles explicit-time
utimensat() calls when a timestamp delegation is held.

When the server grants an OPEN_DELEGATE_WRITE_ATTRS_DELEG (RFC 9754),
the client caches explicit-time utimensat() updates locally and flushes
them at unmount / delegation return in a SETATTR carrying
FATTR4_TIME_DELEG_ACCESS and FATTR4_TIME_DELEG_MODIFY (in the same
compound as DELEGRETURN). Per RFC 9754 (Section 5), TIME_DELEG_* is
only meant for I/O-driven time progression during the delegation --
values within [original time, current server time] -- where updates
before the original time are ignored and updates past the current
server time are clamped. All three explicit timestamps I tested (1960
and 2020, before the original time; 2030, past the current server time)
fall outside that window, so knfsd replies NFS4_OK with both attributes
listed in attrsset but doesn't apply them, and the explicit timestamps
are silently lost.

In practice, any explicit-time utimensat() over NFSv4.2 while a
delegation is held -- touch -t, cp -p timestamp preservation, tar
extraction with explicit times -- loses its timestamp update. Plain
touch (UTIME_NOW) is not affected. It looks like the client should use
plain FATTR4_TIME_ACCESS_SET / FATTR4_TIME_MODIFY_SET (or an immediate
SETATTR) for explicit-time utimensat(), and reserve TIME_DELEG_* for
I/O-driven time progression.

Here is the setup:
- VM running Fedora 46, with both client and server on the same host
  (NFS_SERVER is localhost). The exported filesystem is XFS on a real
  test block device (not a loop device or memory-backed fs); a local
  touch -t + stat on the exported directory confirms the underlying
  XFS handles negative timestamps properly.
- Kernel: 7.4.0-0.rc6.261210g07aa4b02beee.49.fc46.x86_64 (Fedora stock),
  negotiating NFSv4.2. I also saw the same flapping generic/258
  failures on a custom 7.4.0-rc4-mainline+ build, so this isn't
  specific to the Fedora tree (though those runs predated the packet
  captures below, which are all from the fc46 kernel).
- nfs-utils 3.1.1-0.fc46
- Client mount options (findmnt -no OPTIONS):
  rw,relatime,context=system_u:object_r:root_t:s0,vers=4.2,
  rsize=1048576,wsize=1048576,hard,proto=tcp,sec=sys
- Server export options (exportfs -v): rw,no_root_squash,insecure

Reproducer:
  With upstream fstests, using the classic nfs test config
  (no special branches needed):

    Server: nfs-server running, with /etc/exports entries like
        /export/test     <client>(rw,no_root_squash,no_subtree_check)
        /export/scratch  <client>(rw,no_root_squash,no_subtree_check)
    and the exported filesystem supporting negative timestamps
    (xfs on a real device; verify with a local touch -t + stat).

    Client: local.config

        export FSTYP=nfs
        export TEST_DEV=localhost:/export/test
        export TEST_DIR=/mnt/ntest
        export SCRATCH_DEV=localhost:/export/scratch
        export SCRATCH_MNT=/mnt/nscratch

    Run:

        ./check generic/258
        ./check -i 5 generic/258     # the failure needs the delegation
                                     # granted; in our lab 8 of 9 single
                                     # runs failed

    Failure signature:

        Timestamp wrapped: 1797xxxxxx
        (see .../generic/258.full for details)

    Control: sysctl -w fs.leases-enable=0 on the server makes
    generic/258 pass consistently; restore it afterwards.

    (On Fedora with SELinux enforcing, the client mount may need
    -o context=system_u:object_r:root_t:s0 - our lab's config carried
    that option.)

Simple reproducer:

  touch -t 196001010101 <mnt>/file
  stat -c %X <mnt>/file            # shows -315644340 (client cache)
  umount <mnt>
  stat -c %X <server-path>/file    # still the creation epoch

Here is what shows up on the wire (tshark -i lo -f "port 2049"):

1. On the initial OPEN of the new file, the server grants a write
   delegation with delegated timestamps:

     V4 Reply OPEN StateID: 0xafa9
         Delegation Type: OPEN_DELEGATE_WRITE_ATTRS_DELEG (5)

2. While the delegation is held, no SETATTR goes out. The capture
   window covering two touch -t 196001010101 calls (one creating the
   file, one on the existing file) shows 6 packets total -- OPEN
   (call/reply), ACCESS (call/reply), and ACKs -- with no SETATTR
   anywhere (the second touch is absorbed by the client
   cache/delegation). The same happens for a positive explicit time
   (touch -t 202001010101): no SETATTR.

   Right after the touch, the client shows atime=-315644340 and
   mtime=-315644340 locally, while the server still has the creation
   epoch for both. That part is expected while the delegation is held;
   checking stat on the server after 5, 10, 20, 30, 40, and 45 seconds
   confirms the writeback timer doesn't flush it either.

3. At unmount, the client flushes the cached timestamps in the
   delegation-return compound:

     V4 Call  SEQUENCE, PUTFH, SETATTR, GETATTR, DELEGRETURN
         SETATTR (34)
             Attr mask: 0x00300000 (Time_Deleg_Access, Time_Deleg_Modify)
                 seconds: 18446744073393907276   (= -315644340 as int64)
                 nseconds: 0
                 seconds: 18446744073393907276
                 nseconds: 0
     V4 Reply SETATTR | DELEGRETURN
         Status: NFS4_OK (0)
         attrsset Attr mask: 0x00300000 (Time_Deleg_Access, Time_Deleg_Modify)
     ... DESTROY_SESSION, DESTROY_CLIENTID

   Yet comparing server-side stat before and after umount shows both
   atime and mtime completely unchanged at the creation epoch. For the
   future explicit time (touch -t 203001010101), the server's times
   likewise showed no visible change (either because clamping landed in
   the same second or because it wasn't applied).

4. As a control, disabling delegations on the server with
   "sysctl -w fs.leases-enable=0" makes the problem disappear. Running
   touch -t 196001010101 <file> then gets an OPEN reply with no
   delegation, SETATTR is sent immediately using normal time
   attributes, and both client and server end up with atime=-315644340
   (I restored fs.leases-enable=1 afterwards). Plain touch <file>
   (UTIME_NOW) also updates the server's mtime normally even while a
   delegation is held.

This explains the flapping we've been seeing in fstests generic/258
(which runs touch -t 196001010101, stat %X, _test_cycle_mount, and
stat %X again, failing if the timestamp comes back >= 0). When a
delegation is granted, the first stat hits the client attribute cache
and passes, _test_cycle_mount flushes TIME_DELEG_* which knfsd does not
apply per RFC 9754, and the post-remount GETATTR returns the creation
epoch ("Timestamp wrapped: 1797xxxxxx"). When no delegation is granted
(depending on server state/timing), SETATTR goes out immediately and
the test passes. That matches our run stats: 3 failures out of 6 runs
on modern nfs, 8 failures out of 9 runs on legacy nfs, and 100% pass
with leases disabled.

A few things I haven't dug into yet:
- Whether the client should split explicit-time utimensat() from
  I/O-generated time updates when a timestamp delegation is held (e.g.
  routing the former to TIME_ACCESS_SET / TIME_MODIFY_SET around
  encode_attrs in fs/nfs/nfs4xdr.c).
- Why the SETATTR reply's attrsset still lists TIME_DELEG_ACCESS and
  TIME_DELEG_MODIFY even when the out-of-window values are not applied.
- The exact RFC 9754 handling for the future-time case (2030): clamp vs
  ignore, since I saw no visible change.
- Whether SETATTRs carrying FATTR4_TIME_DELEG_* outside the
  delegation-return path behave the same way.
- Both atime and mtime are lost; I didn't verify ctime behavior.

Thanks,
Zorro
