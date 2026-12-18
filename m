Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598718;
	b=CZ+nUnd4xdaBk3egIKhRvQtmJ92fsgSJPa+u4Fbzu+C9wagQHRWtKJC+vZWi355rtBEB
	 uVsErb+m5MpUqhEJZQ+vkLUn58oR2ihqfEhgg9IROcpW6ryEZa6NgIXtWEATYYEmDEhaP
	 /bazyUeHpyJuD6VZ1GT6OGCibllRtvN/Nnc47jHM54kFRekr4jUW3zYfoTgwiw3U6LNfd
	 TzIuWDoA65KN0WChhv7jXEm1ncENz3aCQlHJBvVp22qrsFwjTS3Cy4RX8a/bpl2hVfl9w
	 +KKAf07AnnPR5q9VlQxfNCo4nBzpWULuAqKtenF6LskFuVKfTxV+PblsZpMFmfaD9DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598718;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=O7hPzMP+k0z1BPWp0ng79zQEpY6AGN9ecyabThuW3OM=;
	b=GLMp+YzimU8bBuTMjlGmAt/dSLrmadPBHhUnOnIvEB5yIorevJ8rKA9XXFsy3SP12IP2
	 hNLKOWlxDdOBeuCxn2e0r1s+y3PJZnEmQwb/YTLBiP8K/gKH2wCwdzH8YKIvUzj71Zzty
	 uJuQFkJkA5cPiVXLLXx7RsiO0eHCFM5xFHdAJtCd7xJhYC1B3PWzBWex08CcTwjjq9n4d
	 k+g7wQ+9OiNlJJz9iearVDFYizkbbsy3UQitYcjUoPm6jcBp82mbueh6iDaHtv+F1kXYL
	 sUPe4IoBSdG0wRAFTe4AMISXAir6n3Ym5r8W5MctwPwlgQI6NmgJxW5m0mBHiG267AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZ4QnWwD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AC360A5BE1;
	Fri, 18 Dec 2026 12:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZ4QnWwD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CFAE1F00AF3;
	Fri, 18 Dec 2026 12:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598718;
	bh=O7hPzMP+k0z1BPWp0ng79zQEpY6AGN9ecyabThuW3OM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WZ4QnWwDqblFFEyNQExETvod9l1PYqvUuLQ3xSZPagcvWKaNAW6kLkXYqGWN9LvXI
	 pABlfQpF5fM+iY851Gdrirk0N3qx64apehukxB9DMTDBrszR4AVt8XppfP7PZOu5He
	 gSDTjyVTl+fCGPxZEvwOPn4107PaeeTQ150CxbAYA4Z9CF4TlQZHgKB/dcAXPT2/WL
	 y9dgj6IAqapJV6S/u0wKwCGvqyPRU6GqRuskyzPp04m57HFAgzEsdRbmWzOEc8zlxa
	 UGWnq+rKF9FWKKdHNOJYH3ZrVhtCSQ3p+xWg5KKreM4MU5RK8r9Y6LLV6VjVslJpby
	 glQUUYo8UKAAg==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:58:18 -0500
Subject: [PATCH v4 13/13] selftests/nfsd: test timestamp delegations as a
 local process sees them
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-delegts-wt-v4-13-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
In-Reply-To: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=14938; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=zJ1Ho/BY64Xo17JWPUJS9/sCq9XBlPWQodkFxZBwZ8A=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJS3wNJCqOsF9anxTPDt7M0ZdvSqwVtDM5AoRX
 E78U3857Z6JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUt8AAKCRAADmhBGVaC
 FZ5dEAC7c6GR/FbolFGXB9wbeH3NMgIXjQ2UNyADcGqlUUF0mckgNeHNFsFky2g8audZq7hYIbx
 Z8xh+O3nml3O9i62GpfRcsVfUHhAWP41ZwnKKoLLEiI0T1s+XmKV3hvG+NJ8m1jU63QNWBtlAQZ
 Hcvq32Ya677izim0ADtvGY2x5FiN0UBmZnXAQde7aCYycIqWnWIyjkl1AfFl7kv/KNz+I4zPcP3
 ULsG5vtE32vo7PSrjNWfAzOkcqolwsMhhUNMUWXU+BRtv+5hVxVBn0bTVdl5meGGDLBn/EvWc9r
 4DgNgK9+fEmJ/1I/6sq4Zi+utJl3kp1GDQnL79GoSTImI3aCJVub1/yI14JjH7rWPYo9EKAOAby
 svFmVz1RaqxJ8pk3ToEeFtxQdvHffK0C8UptFWnmpToVsEqkEADGqp8Uk9gtCcdqsY2UMkBsnFC
 Jcv9Ydact/6PEx5tK0bMZTJ7Sf8IGde91TA22y6PnYyyJhC7OeOgCW6uy5yKY5ekNSh7XeI5uxx
 mKbr5WJgMhkmLNkgENoy3lcFwcObXD4E/zEtlj3YCkBjhSkFB9Kk+TXlMqDyfhHuQc5owsqUJlQ
 ahbX9cMNz2b78Gc4+FpY/3UlWLWCcg7sTWhfUt27JLLlpSkTfWi84geWXUnrHT4uIrMPeOwCjH0
 ILVSlCieArRLOpA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

In a private network and mount namespace, start an NFSv4-only nfsd that
exports a tmpfs, mount it with the kernel's NFSv4.2 client over
loopback, write files under OPEN_DELEGATE_WRITE_ATTRS_DELEG delegations,
break the delegations with a local open, and stat the exported files
directly:

- flushed write: while the client holds the delegation, its flushed
  WRITE doesn't move the file's mtime, and once the delegation is
  returned, the file's mtime is the one the client gave its write. So
  mtime never goes back below what a local process saw. Fails if the
  client's own mtime didn't move with the write.
- newer client time: a time the client sets past the server's mtime is
  applied when the delegation is returned. Fails if the delegation was
  returned before the recall.

The server, its exports, mountd and its lease and grace settings go away
with the namespaces. nfs-utils runs there with empty configuration, so
that the host's can't put the export table outside the private state
directories or move the server's port or its lease and grace times. The
run inside the namespaces checks that they are new, and that it holds
the instance lock, before it touches anything. LOCALIO can only be
turned off host-wide: the test turns it off while it runs, restores it
first thing in its cleanup, and takes a lock so that only one instance
runs at a time. The cleanup ignores TERM, which the kselftest runner
doesn't follow with KILL, so it bounds the unmount itself. The test
needs root, unshare, ip, flock and nfs-utils, and skips when leases are
disabled, when it can't create the namespaces or mount nfsd in them, or
when nfsd or the client lacks NFSv4 or NFSv4.2 support. A test whose
client didn't get a timestamp delegation skips, and if neither did, the
whole run reports a skip rather than a pass.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 tools/testing/selftests/nfsd/Makefile            |   3 +
 tools/testing/selftests/nfsd/config              |   5 +
 tools/testing/selftests/nfsd/nfsd_deleg_times.sh | 312 +++++++++++++++++++++++
 3 files changed, 320 insertions(+)

diff --git a/tools/testing/selftests/nfsd/Makefile b/tools/testing/selftests/nfsd/Makefile
index 25c9346954be..d671db3b330d 100644
--- a/tools/testing/selftests/nfsd/Makefile
+++ b/tools/testing/selftests/nfsd/Makefile
@@ -7,4 +7,7 @@ TEST_GEN_PROGS += nfsd_lockd_netlink
 TEST_GEN_PROGS += nfsd_netns_isolation
 TEST_GEN_PROGS += nfsd_netns_stress
 
+TEST_PROGS := nfsd_deleg_times.sh
+TEST_INCLUDES := ../kselftest/ktap_helpers.sh
+
 include ../lib.mk
diff --git a/tools/testing/selftests/nfsd/config b/tools/testing/selftests/nfsd/config
index c6407806b58b..2ef032cabcd5 100644
--- a/tools/testing/selftests/nfsd/config
+++ b/tools/testing/selftests/nfsd/config
@@ -12,6 +12,11 @@ CONFIG_INOTIFY_USER=y
 CONFIG_SUNRPC=y
 CONFIG_NFSD=y
 CONFIG_NFSD_V4=y
+# nfsd_deleg_times.sh mounts the export with the kernel client, all in
+# its own network namespace
+CONFIG_NFS_FS=y
+CONFIG_NFS_V4=y
+CONFIG_NFS_V4_2=y
 
 # nfsd_netns_stress leans on lockdep to find anything; without these the
 # soak still runs but proves very little.
diff --git a/tools/testing/selftests/nfsd/nfsd_deleg_times.sh b/tools/testing/selftests/nfsd/nfsd_deleg_times.sh
new file mode 100755
index 000000000000..cc97908204b7
--- /dev/null
+++ b/tools/testing/selftests/nfsd/nfsd_deleg_times.sh
@@ -0,0 +1,312 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Timestamp delegations (RFC 9754) as a local process on the server sees
+# them. An NFSv4.2 client mounts a tmpfs exported by an nfsd running in a
+# private network and mount namespace, over loopback, and writes files
+# under OPEN_DELEGATE_WRITE_ATTRS_DELEG delegations. A local process
+# stats the exported files directly.
+#
+# - The client is the authority for the file's times while it holds the
+#   delegation: its flushed WRITE doesn't move mtime, and when it returns
+#   the delegation, the mtime the client gave its write is the file's
+#   mtime. mtime never goes back below what a local process saw.
+# - A time the client sets past the server's mtime is applied when the
+#   delegation is returned.
+#
+# The server, its exports, mountd and its lease and grace settings live
+# and die with the namespaces. LOCALIO, which would bypass nfsd for the
+# client's I/O, can only be turned off for the whole host: it is off
+# while the test runs, and restored afterwards.
+#
+# Needs root, unshare, ip, and nfs-utils (rpc.nfsd, rpc.mountd, exportfs,
+# mount.nfs4).
+
+SELF="$(readlink -f "$0")"
+DIR="$(dirname "$SELF")"
+source "${DIR}"/../kselftest/ktap_helpers.sh
+
+# stat's decimal point and the messages matched below
+export LC_ALL=C
+
+NFSD=/proc/fs/nfsd
+LOCALIO=/sys/module/nfs/parameters/localio_enabled
+LOCK=/run/nfsd_deleg_times.lock
+NS_ARG=--in-private-namespaces
+WORK=
+MOUNTD_PID=
+NFSD_STARTED=
+SAVED_LOCALIO=
+DELEG=
+
+skip_all() {
+	ktap_skip_all "$*"
+	exit "$KSFT_SKIP"
+}
+
+# Outside the namespaces: check what's needed, then run in new ones. An
+# argument marks the run inside them, which an inherited environment
+# can't do, and the run inside checks that they are new.
+if [ "$1" != "$NS_ARG" ]; then
+	ktap_print_header
+	[ "$(id -u)" -eq 0 ] || skip_all "must be run as root"
+	for cmd in unshare ip flock rpc.nfsd rpc.mountd exportfs mount.nfs4 \
+		   stat timeout touch; do
+		command -v $cmd > /dev/null || skip_all "$cmd not found"
+	done
+	# nfsd grants delegations only if leases are enabled
+	[ "$(cat /proc/sys/fs/leases-enable 2> /dev/null)" != 0 ] ||
+		skip_all "leases are disabled (fs.leases-enable)"
+	unshare --net --mount true 2> /dev/null ||
+		skip_all "can't create network and mount namespaces"
+	# One instance at a time: LOCALIO is shared by the whole host
+	exec 9> "$LOCK" || skip_all "can't create $LOCK"
+	flock -n 9 || skip_all "another instance is running"
+	exec unshare --net --mount --propagation private "$BASH" "$SELF" "$NS_ARG"
+fi
+
+# setup() overlays /run, /var/lib/nfs and the NFS configuration, and
+# starts nfsd: do that only in namespaces of this test's own, whatever
+# the argument says,
+for ns in net mnt; do
+	self=$(readlink /proc/self/ns/$ns) && init=$(readlink /proc/1/ns/$ns) &&
+		[ "$self" != "$init" ] ||
+		skip_all "$NS_ARG given outside new namespaces"
+done
+# and only with the instance lock, which the run outside passes on fd 9
+flock -n 9 2> /dev/null || skip_all "$NS_ARG given without the instance lock"
+
+cleanup() {
+	# Restore LOCALIO first, and even if the runner's timeout fires
+	# now, so that a stuck unmount can't leave it off host-wide
+	trap '' HUP INT TERM
+	[ -n "$SAVED_LOCALIO" ] && echo "$SAVED_LOCALIO" > "$LOCALIO"
+	exec 3>&- 2>/dev/null
+	if [ -n "$WORK" ]; then
+		# A plain unmount lets the client's last RPCs, such as a
+		# delayed CLOSE, finish while nfsd still answers them. TERM
+		# is ignored here and the runner doesn't follow it with
+		# KILL, so bound it, or a stuck one would hang the runner.
+		timeout -s KILL 60 umount "$WORK/mnt" 2>/dev/null ||
+			umount -f -l "$WORK/mnt" 2>/dev/null
+		exportfs -u "127.0.0.1:$WORK/export" 2>/dev/null
+	fi
+	# All in this test's own network namespace
+	[ -n "$NFSD_STARTED" ] && rpc.nfsd 0 2>/dev/null
+	# mountd ignores TERM while it starts, and has nothing to save
+	[ -n "$MOUNTD_PID" ] && kill -KILL "$MOUNTD_PID" 2>/dev/null &&
+		wait "$MOUNTD_PID" 2>/dev/null
+	if [ -n "$WORK" ]; then
+		umount "$WORK/export" 2>/dev/null
+		rm -rf "$WORK"
+	fi
+}
+
+# A file's mtime in nanoseconds, as stat(2) reports it
+mtime_ns() {
+	local t
+
+	t=$(stat -c %.9Y "$1") || return 1
+	echo $(( ${t%.*} * 1000000000 + 10#${t#*.} ))
+}
+
+ns_to_ts() {
+	printf '%d.%09d' $(( $1 / 1000000000 )) $(( $1 % 1000000000 ))
+}
+
+deleg_state() {
+	grep -h "type: deleg" $NFSD/clients/*/states 2>/dev/null | grep "\"/$1\""
+}
+
+# Open $1 on the client as fd 3 until the open gets a write delegation,
+# and set DELEG to its state line. Grace has to end first. Not run in a
+# subshell, which would close fd 3.
+open_with_deleg() {
+	for _ in $(seq 1 60); do
+		exec 3<>"$WORK/mnt/$1"
+		DELEG=$(deleg_state "$1")
+		[ -n "$DELEG" ] && return 0
+		exec 3>&-
+		sleep 1
+	done
+	return 1
+}
+
+# Break the client's delegation on $1 with a local open, which waits for
+# the client to return it, then wait until nfsd no longer lists it.
+return_deleg() {
+	timeout 60 cat "$WORK/export/$1" > /dev/null || return 1
+	for _ in $(seq 1 30); do
+		[ -z "$(deleg_state "$1")" ] && return 0
+		sleep 1
+	done
+	return 1
+}
+
+# Open $1 with a timestamp delegation, or report why the test can't
+# run. Returns 1 for a failure, 2 for a skip, after reporting either.
+open_with_ts_deleg() {
+	local name=$1 what=$2
+
+	if ! open_with_deleg "$name"; then
+		ktap_test_fail "$what: no write delegation"
+		return 1
+	fi
+	case "$DELEG" in
+	*"access: wa"*) return 0 ;;
+	esac
+	exec 3>&-
+	ktap_test_skip "$what: client didn't get a timestamp delegation"
+	return 2
+}
+
+setup() {
+	local err saved
+
+	ip link set lo up || return 1
+	# Private copies of the state nfs-utils keeps in files
+	mount -t tmpfs tmpfs /run || return 1
+	mount -t tmpfs tmpfs /var/lib/nfs || return 1
+	mkdir -p /var/lib/nfs/v4recovery
+	touch /var/lib/nfs/etab /var/lib/nfs/rmtab
+	# And empty configuration: the host's could put that state outside
+	# the masks (state-directory-path), reapply its own lease and grace
+	# times, or move the server or the mount off what this test expects
+	: > /run/empty.conf || return 1
+	for conf in /etc/nfs.conf /etc/nfsmount.conf; do
+		if [ -e "$conf" ]; then
+			mount --bind /run/empty.conf "$conf" || return 1
+		fi
+		if [ -d "$conf.d" ]; then
+			mount -t tmpfs tmpfs "$conf.d" || return 1
+		fi
+	done
+
+	modprobe nfsd 2> /dev/null
+	# Without a mount of its own, $NFSD would be the host's
+	mount -t nfsd nfsd $NFSD 2> /dev/null || skip_all "can't mount nfsd"
+	[ -e $NFSD/threads ] || skip_all "nfsd not available"
+	[ -e $NFSD/versions ] && grep -q "+4" $NFSD/versions ||
+		skip_all "nfsd has no NFSv4 support"
+	modprobe nfsv4 2> /dev/null
+	grep -qw nfs4 /proc/filesystems || skip_all "no NFSv4 client"
+
+	if [ -e "$LOCALIO" ]; then
+		saved=$(cat "$LOCALIO") || return 1
+		echo N > "$LOCALIO" || skip_all "can't turn LOCALIO off"
+		# Restore only what was turned off
+		SAVED_LOCALIO=$saved
+	fi
+
+	WORK=$(mktemp -d) || return 1
+	mkdir "$WORK/export" "$WORK/mnt" || return 1
+	mount -t tmpfs -o size=64M tmpfs "$WORK/export" || return 1
+
+	echo 10 > $NFSD/nfsv4leasetime || return 1
+	echo 10 > $NFSD/nfsv4gracetime || return 1
+	exportfs -o rw,no_root_squash,fsid=0,insecure,no_subtree_check \
+		"127.0.0.1:$WORK/export" || return 1
+	# NFSv4 only: no rpcbind, no MOUNT protocol, no lockd. Without the
+	# instance lock, so that a mountd left behind can't hold it.
+	rpc.mountd -F -N 2 -N 3 9>&- &
+	MOUNTD_PID=$!
+	rpc.nfsd -N 2 -N 3 4 2> /dev/null || rpc.nfsd -N 3 4 || return 1
+	NFSD_STARTED=1
+
+	if ! err=$(mount -t nfs4 -o vers=4.2 127.0.0.1:/ "$WORK/mnt" 2>&1); then
+		case "$err" in
+		*"not supported"*) skip_all "no NFSv4.2 client: $err" ;;
+		esac
+		ktap_print_msg "$err"
+		return 1
+	fi
+}
+
+# While the client holds the delegation, its flushed WRITE doesn't move
+# the file's mtime. Once the delegation is returned, the mtime the client
+# gave its write is the file's mtime, so mtime doesn't go back below
+# anything a local process saw.
+test_flushed_write() {
+	local what="flushed write" before client during after
+
+	open_with_ts_deleg f1 "$what" || return
+	before=$(mtime_ns "$WORK/export/f1") ||
+		{ ktap_test_fail "$what: stat failed"; return; }
+	# A stamp of the WRITE would differ from the mtime at create
+	sleep 0.1
+	printf 'data' >&3 || { ktap_test_fail "$what: write failed"; return; }
+	sync "$WORK/mnt/f1" || { ktap_test_fail "$what: sync failed"; return; }
+	client=$(mtime_ns "$WORK/mnt/f1") &&
+		during=$(mtime_ns "$WORK/export/f1") ||
+		{ ktap_test_fail "$what: stat failed"; return; }
+
+	return_deleg f1 ||
+		{ ktap_test_fail "$what: delegation not returned"; return; }
+	after=$(mtime_ns "$WORK/export/f1") ||
+		{ ktap_test_fail "$what: stat failed"; return; }
+	exec 3>&-
+
+	ktap_print_msg "local mtime at open $(ns_to_ts "$before")," \
+		"after the flushed write $(ns_to_ts "$during")," \
+		"client mtime $(ns_to_ts "$client")," \
+		"after return $(ns_to_ts "$after")"
+	if [ "$during" -ne "$before" ]; then
+		ktap_test_fail "$what: mtime moved while the client held the delegation"
+	elif [ "$client" -le "$before" ]; then
+		ktap_test_fail "$what: client's mtime didn't move with its write"
+	elif [ "$after" -ne "$client" ]; then
+		ktap_test_fail "$what: client's mtime not applied on return"
+	else
+		ktap_test_pass "$what: client's mtime applied on return"
+	fi
+}
+
+# A time the client sets past the server's mtime is applied on return.
+test_newer_client_time() {
+	local what="newer client time" server want before after
+
+	open_with_ts_deleg f2 "$what" || return
+	printf 'data' >&3 || { ktap_test_fail "$what: write failed"; return; }
+	sync "$WORK/mnt/f2" || { ktap_test_fail "$what: sync failed"; return; }
+	server=$(mtime_ns "$WORK/export/f2") ||
+		{ ktap_test_fail "$what: stat failed"; return; }
+	# Half a second past the server's mtime, and in the past by the return
+	want=$(( server + 500000000 ))
+	sleep 1
+	touch -m -d "@$(ns_to_ts "$want")" "$WORK/mnt/f2" ||
+		{ ktap_test_fail "$what: touch failed"; return; }
+
+	# The time must still be the client's alone, under its delegation
+	before=$(mtime_ns "$WORK/export/f2") ||
+		{ ktap_test_fail "$what: stat failed"; return; }
+	if [ -z "$(deleg_state f2)" ] || [ "$before" -eq "$want" ]; then
+		ktap_test_fail "$what: delegation returned before the recall"
+		return
+	fi
+
+	return_deleg f2 ||
+		{ ktap_test_fail "$what: delegation not returned"; return; }
+	after=$(mtime_ns "$WORK/export/f2") ||
+		{ ktap_test_fail "$what: stat failed"; return; }
+	exec 3>&-
+
+	ktap_print_msg "server mtime $(ns_to_ts "$server")," \
+		"client set $(ns_to_ts "$want"), after return $(ns_to_ts "$after")"
+	if [ "$after" -eq "$want" ]; then
+		ktap_test_pass "$what: applied on return"
+	else
+		ktap_test_fail "$what: applied on return"
+	fi
+}
+
+trap cleanup EXIT
+setup || ktap_exit_fail_msg "setting up the NFS export failed"
+ktap_set_plan 2
+test_flushed_write
+test_newer_client_time
+# If neither test got a timestamp delegation, nothing was tested
+if [ "$KTAP_CNT_SKIP" -eq "$KSFT_NUM_TESTS" ]; then
+	ktap_print_totals
+	exit "$KSFT_SKIP"
+fi
+ktap_finished

-- 
2.56.1

