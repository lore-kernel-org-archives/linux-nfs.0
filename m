Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410972;
	b=Ts77bua4iP3+kUs9Ux0oZt9n/8wOXPIuhFEyquEKKmNM7hmzRNZClbpqedADtOyXNHEy
	 5ly3HIC/scQi4IxkzQFDNs7DHeYRnAfWqzwR9vfc+qUCqig8ig7ss2dPM0jjUIa0gp+EX
	 AwInKtphciS4wX2+XLDpNpsgbzGTQDVXGOpePaWvimQl2ojche74GVrE2NdnogSJz3ECk
	 aWc0Wdy51edTIo1AICA0sAWL5L2cBzVQm7KwBPNlEuYRuigbkhYB1DB+EDBQMCZQzL6Fz
	 DxSWPhVC4FramPCPawO+z49MCAs1pSBt2YZV3KsewsdLxg7E6h1N7CvlbG1Ausml26Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ml7x1vza5fYP20fFPd+Nl8nUm90bnziUzv4b7uUOBTw=;
	b=NnwBgrOrqRWnDdOpgbgp99txmBN+BhCKL7EMR5rHDIgWar6ZzS+BeADQUSjKtAEWK5bc
	 IxpInSv0HKbT55Fwb7fm9+59LXBNksg8tcVuOfUpLi0+6/6YJ8irCjwSipnh3dmmcjbLv
	 CNiL0bHu/nPkMVsw7ihdeG6xNm0pA+kVcmNsLGj6RoCykzRd+EGcE/bu4ap2H4+WSEkiL
	 99jTEOkw+lTLX7VFrGueXSGUmwThkfKUrA3DEBoJEmiFrnIn1AUXDovssmfazo8KjP2fP
	 T+QaNJOrAGn7Qy0ONn+Eqbvg3xQrZs+nFydz45BpUxzdEYYJp23nQ1cvltX/iWffjEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfBWhtMR;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CA5606A31F
	for <linux-nfs@vger.kernel.org>; Sun, 27 Dec 2026 22:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9CA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfBWhtMR
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b92735a6a5so33268867b3.1
        for <linux-nfs@vger.kernel.org>; Sun, 27 Dec 2026 14:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798410971; x=1799015771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ml7x1vza5fYP20fFPd+Nl8nUm90bnziUzv4b7uUOBTw=;
        b=zfBWhtMRQI1vOOhiORYPVAEJju4O1TSDYGX8mF0UcxDV3G5/39jwIHfhR8WVzut0Xu
         Bv8MIj67B+VlGUl249Y57IG4DHzF8PFtkQ3tIfvM3IhHb5y+FyNqMjHdjHRAbBg9WhHv
         GLVe7YA8VdCsC5iledn61jtenOqUldS4XndYhMeeypmPFTlAXAZWRffwnXLHUSZQlYtd
         DwuK7zLISkFMPtYArSe5hYp6k0Q3+YrMuxyQuw+RhjInE9OIkVGXqKuLpJcL4X3Tg3yx
         gXd60vwchH5A3I73nt/miu8MAlnFKyHcSIxn72/9kmDXpSeFvTc//R/oafs0L39gOoM7
         blkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798410971; x=1799015771;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ml7x1vza5fYP20fFPd+Nl8nUm90bnziUzv4b7uUOBTw=;
        b=b5YXBeCqiaMTPG7uyFJpq/jbAn2T8C2njv3K+f+ESvXPjJUoMyVpdUpgp+TZF7I6HX
         F/TTHJZAcuHcXdm1i2foRDelPBycwIOGv1V0F9Uqn0hK6GhnNZ39DAHsMNeADu/mmC8d
         30A2BiI71F4TMFZ70R1f9xB5BH75jzhlsxYU935tAMz0ZREgwwtmWZ2fYNcU8ZMCgh4x
         f+NQoOh8kHpwBNta0KamBuWf3Hy7Dw4C+7rhE05moTqTmR07/mZ/Zw6LgLglZg1fatUg
         DWIrs4Va5ica5abRZD1wPhkLvYpIJejxF4olH+Qg8F/BL9dMv1B46ZVnEN+8VnwOspnw
         PiUg==
X-Gm-Message-State: AB4q+uH4Rmo4rrWhC4xXU5OgKbgBpSoQynChCawhec3uKkZR2zRcJnn7
	POw0wo441oGs/M2KX5W8VtnMs14/lfP0FnTObf6bEXTXnwSFyy9r6ryf
X-Gm-Gg: AZFdTZfx/0Nd6Ad8JWiiSvvX325Y69pX5CUe6xfQyU7rPMAHONFeMBlmHMDjRDHxNUI
	YgdDCOsIs80UekQpz89iesrYd7MfoumY34LO22OsfPrkrbUdMU0PK4i/mPTqss497lIefot0FOQ
	uIveJj0vHY0NGbjT9GIZX0K5FPvXIgA6Jlg2bUzMjrzr9eBBQLNVzLUyHDJ1lwqx4tm4cxIoV2/
	rkfUb44nsevQIHCXRe/CYLLludMW6o8rkCc3dQBRnsgbSBkFZL2vGuTlO0uhK8UeaKruG+8R1ir
	0k8XHUOqPjjs84JXc0Fyqb14WaazwzBfxoeTYwLF2lQhF/6z8yckHNWofXbHz0GHX1kX7+roG2H
	hpzXGaEkYtKkpWMgppdyLNDA0ToD4t0RitStnCT+GAyci2EjHxofxUusZOYNJzQHWa7tKkbX6gX
	YDf4LpUzssJY/U4KbU6Z1BBfEiypsQjLNxgFeU4hEb/rtnFhiZV/C4OHwRcsFlhLE5Tk7ZLCguM
	ehGaZeHQ9L1u8PFVMyL4I1LcPQKvdzjnZf+vlw+52l40STnP+CBH40PPRRUTs/ayxHh/hzPFnfA
	gfz2HVQhFxFnq9dIEvnKu8gM7sdJbOWHK4+meR7gkUhheJWzzeBt8y9aUyLwN0gTM6RTId0=
X-Received: by 2002:a05:690c:f8f:b0:8b4:b5e4:e7a4 with SMTP id 00721157ae682-8b91924c6f6mr68670017b3.21.1798410970694;
        Sun, 27 Dec 2026 14:36:10 -0800 (PST)
Received: from localhost.localdomain ([73.23.52.85])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eac80fsm116247137b3.24.2026.12.27.14.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:36:10 -0800 (PST)
From: Samson Babaiants <babayants.s@gmail.com>
To: trondmy@kernel.org,
	anna@kernel.org
Cc: linux-nfs@vger.kernel.org,
	bcodding@hammerspace.com,
	neil@brown.name
Subject: [PATCH] NFSv4: count only lost locks in the "lost N locks" warning
Date: Sun, 27 Dec 2026 17:34:51 -0500
Message-ID: <20261227223451.2921-1-babayants.s@gmail.com>
X-Mailer: git-send-email 2.43.0.windows.1
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

After recovering its state, the NFSv4 client reports how many locks it
has lost:

  NFS: localhost: lost 3 locks

This number is often wrong, in both directions.

It counts every lock state without NFS_LOCK_INITIALIZED, that is, every
lock owner without a lock on the server. A process that only waits for a
lock has such a lock state too, as nfs4_proc_lock() attaches it before
the first LOCK request. So when the server restarts while one process
holds a lock and three others wait for it, the client reclaims the lock
and still reports "lost 3 locks".

At the same time, a lock that really is lost can be missing:

 - Commit ef8d98f20dfc ("NFS: avoid spurious warning of lost lock that
   is being unlocked.") skips the lock states with NFS_LOCK_UNLOCKING.
   The first unlock sets this flag and nothing clears it, so if a
   process unlocks one byte range and later loses another one, the loss
   isn't counted.

 - If an NFSv4.0 server revokes a lock, its lock state keeps
   NFS_LOCK_INITIALIZED, so the loss isn't counted either.

Since commit dce2630c7da7 ("NFSv4: always set NFS_LOCK_LOST when a lock
is lost."), a lock that could not be recovered is marked with
NFS_LOCK_LOST, which also makes I/O under that lock fail with -EIO.
Count the lock states with this flag. It stays set as long as the lock
state exists, so remember in NFS_LOCK_REPORTED that the lock has been
counted. Otherwise every later recovery would report it again.

A lock that is being unlocked is no longer on the lists that
nfs4_reclaim_locks() walks, so it isn't marked as lost there, and
NFS_LOCK_UNLOCKING is not needed any more. Remove it.

Fixes: 3e2910c7e23b ("NFS: Improve warning message when locks are lost.")
Fixes: ef8d98f20dfc ("NFS: avoid spurious warning of lost lock that is being unlocked.")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Samson Babaiants <babayants.s@gmail.com>
---
How I ran into it: a mail server keeps its data on Amazon EFS (NFSv4.1).
EFS ends a session now and then, and the client recovers within a fraction
of a second. Two test clients logged this warning 50 times within 15 hours,
234 "lost" locks in total, while no lock was lost.

The script below shows it on one machine. On v7.4 (x86_64, not tainted):

  locks on the server:
  2: POSIX  ADVISORY  WRITE 1611 103:04:63975523 0 EOF
  holder: write OK, the lock was not lost
  lost-locks: server restart with 1 holder and 3 waiters
  NFS: localhost: lost 3 locks

With the patch the last line is gone.

I also compared the number in the log with the number of processes that got
-EIO when they wrote under their lock (knfsd on the same machine, LOCALIO
off):

                                                   lost   v7.4  patched
  server restart, 1 holder, 3 waiters                 0      3        0
  the same, the holder on another mount               0      3        0
  server forgot its clients, 1 holder                 1      1        1
  the same with 3 waiters                             1      4        1
  the same, 1 holder that had unlocked another range  1      0        1
  the same with recover_lost_locks=1, 3 waiters       0      3        0
  state revoked with unlock_filesystem, 3 waiters     1      4        1
  the same with NFSv4.0: only the 3 waiters counted   1      3        1

In all, I ran 72 cases (13 scenarios, most of them with POSIX locks and
with flock, on NFSv4.2, 4.1 and 4.0). The number was wrong in 54 of them on
v7.4 and in none with the patch. One scenario restarts the server four
times while 14 processes lock and unlock, to look for the warning that
ef8d98f20dfc fixed. 56 of the cases also ran on a kernel with lockdep,
KASAN, PROVE_RCU, DEBUG_ATOMIC_SLEEP and DEBUG_PAGEALLOC, which reported
nothing.

The changed files build without W=1 and sparse warnings (x86_64
allmodconfig, i386, without NFS_V4_0, without NFS_V4_2). The patch also
applies to next-20261221, but I didn't run that one.

One difference for a lock that is being unlocked: if the server had dropped
its state before the unlock arrived, nfs41_check_expired_locks() marks it
as lost, and it is counted now.

The analysis, the patch, the tests and this text were made with an AI
assistant (Claude Code).

  #!/bin/bash
  # "NFS: ...: lost N locks" counts processes that only wait for a lock.
  # Run as root on a scratch machine with nfs-utils: it restarts the NFS server.
  # Usage: lost-locks.sh [NFS version, 4.2 by default]
  exp=/srv/lost-locks mnt=/mnt/lost-locks opt="rw,no_root_squash,fsid=99"
  sysctl -q fs.leases-enable=0	# no delegations: every LOCK goes to the server
  modprobe nfs			# no LOCALIO: it ignores a lost lock
  lio=/sys/module/nfs/parameters/localio_enabled
  [ ! -e $lio ] || echo N > $lio
  mkdir -p $exp $mnt; touch $exp/f; rm -f $exp/held
  echo "$exp localhost($opt)" > /etc/exports.d/lost-locks.exports
  systemctl start nfs-server; exportfs -r
  mount -t nfs -o vers=${1:-4.2},sync localhost:$exp $mnt || exit 1

  # One holder. After the restart it writes under its lock: -EIO if that is lost.
  ( flock 9; touch $exp/held; sleep 7
    echo data >&9 && echo "holder: write OK, the lock was not lost" ) 9>> $mnt/f &
  until [ -e $exp/held ]; do sleep 1; done	# the grace period may still run
  for i in 1 2 3; do flock $mnt/f true & done	# three waiters
  sleep 1

  echo "lost-locks: server restart with 1 holder and 3 waiters" > /dev/kmsg
  systemctl restart nfs-server
  stat -f $mnt > /dev/null; sleep 3		# the client recovers its state
  echo "locks on the server:"
  grep "POSIX.*:$(stat -c %i $exp/f) " /proc/locks
  wait %1
  dmesg | tac | sed '/lost-locks: /q' | tac | grep -E "lost-locks|NFS: "

  kill $(jobs -p); wait; umount $mnt
  rm /etc/exports.d/lost-locks.exports; exportfs -r

 fs/nfs/nfs4_fs.h   | 2 +-
 fs/nfs/nfs4proc.c  | 1 -
 fs/nfs/nfs4state.c | 4 ++--
 3 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/fs/nfs/nfs4_fs.h b/fs/nfs/nfs4_fs.h
index 2ad2efc43bb9..6bd6ec6202e5 100644
--- a/fs/nfs/nfs4_fs.h
+++ b/fs/nfs/nfs4_fs.h
@@ -155,7 +155,7 @@ struct nfs4_lock_state {
 	struct nfs4_state *	ls_state;	/* Pointer to open state */
 #define NFS_LOCK_INITIALIZED 0
 #define NFS_LOCK_LOST        1
-#define NFS_LOCK_UNLOCKING   2
+#define NFS_LOCK_REPORTED    2
 	unsigned long		ls_flags;
 	struct nfs_seqid_counter	ls_seqid;
 	nfs4_stateid		ls_stateid;
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b9b4..c0fff3fa301e 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -7286,7 +7286,6 @@ static int nfs4_proc_unlck(struct nfs4_state *state, int cmd, struct file_lock *
 		goto out;
 	}
 	lsp = request->fl_u.nfs4_fl.owner;
-	set_bit(NFS_LOCK_UNLOCKING, &lsp->ls_flags);
 	up_read(&nfsi->rwsem);
 	mutex_unlock(&sp->so_delegreturn_mutex);
 	if (status != 0)
diff --git a/fs/nfs/nfs4state.c b/fs/nfs/nfs4state.c
index 8cd178f1da4c..3284acfccd91 100644
--- a/fs/nfs/nfs4state.c
+++ b/fs/nfs/nfs4state.c
@@ -1607,8 +1607,8 @@ static int __nfs4_reclaim_open_state(struct nfs4_state_owner *sp, struct nfs4_st
 		spin_lock(&state->state_lock);
 		list_for_each_entry(lock, &state->lock_states, ls_locks) {
 			trace_nfs4_state_lock_reclaim(state, lock);
-			if (!test_bit(NFS_LOCK_INITIALIZED, &lock->ls_flags) &&
-			    !test_bit(NFS_LOCK_UNLOCKING, &lock->ls_flags))
+			if (test_bit(NFS_LOCK_LOST, &lock->ls_flags) &&
+			    !test_and_set_bit(NFS_LOCK_REPORTED, &lock->ls_flags))
 				*lost_locks += 1;
 		}
 		spin_unlock(&state->state_lock);

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.52.1

