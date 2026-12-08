Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751208;
	b=wB7jlKIov2Ghq5tCT4Lq6uXip6OonAIDZlX4MPTRL7m0X3ke9mlNlWZp8wnZ9s3XGGTs
	 4w5qhjeNNubWlR2QJkE/HTeZcMYkHWanVtKJoEpJvuR2WjeQNjC2xjlA3upQWmAlx7ILx
	 H2J3Y+otdEdB4/xL3sjxuTlqCCkbBbz6a+vveFQ31u3O8z0YMbkvfwe9XjG5JhWBggcmJ
	 987HSUSZ1/a1l8gP5NP5qk2RQYtxut9xlYXLWndOpN2rk5U3lv2ZylfJHx5Quwz9WB5HS
	 nO0V6wCRFYik0ydic6tHVERKO5HzMurtnMX6Wb2qR7dcBLs1HIq7JcH2rCPp4uM6fdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g0Wnk/Yvdy+iwBOhUB/cRHfDGqSLzzeuFIy7nR1r1tQ=;
	b=is89x8m8dzgRGF35NqNwtTu7XddSucpN/7fUx50gjrvWfz20I5QyFYvn//p7ZFWw8Ttn
	 Qh6+tIzYzG/B9RcRZ64gD/2v02ZADeV4L9Uhh51jDgIonE5cB8pkCMQ98tMn9u7oWrZsK
	 dqhO9gWP8CfsDAYSRCrzbxQRiUM+aUJeddlsE4cELogMEMLcbl/v3X6QInfqHz15vp2Si
	 61xPKJD7DjzXQ9aP5FsxkHu8MepmnLTXVulMQyyFAO3kVKmdk3l0BmNPErXMZDAAdEib2
	 WL4U1Oj1r6XCkrnyZZbdbhnHmi2HOxogOxSNajgRxHtPA/mjyFm1Vo8rlnnN0synWtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=I3EMb7wp;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95EC606A330
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 17:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E95EC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=I3EMb7wp
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so39680505e9.2
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 09:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796751206; x=1797356006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g0Wnk/Yvdy+iwBOhUB/cRHfDGqSLzzeuFIy7nR1r1tQ=;
        b=I3EMb7wpcpLOq2Dc4rcVEKFrDIrgiFYRMvPxtqotxZ0vHXtC41niRX7ke573fMX3Fh
         mr6ev+fQ/NTE4ZMwDefkMJs2mZMZDPs6XglVl3XBtBDayKn9QUadZcf2QjJrwRAOwhMK
         iDjHZ8Nw1ZZ9z9oe9U6/XDY0c31RKX6ERKHNVVAPJbiMrXWLhMNQ9RatUn3cpVIp0koY
         lC+37dS60sWbnQn8hvY92ZHyFjn/dheRCCcXWWPVOWevzABLRzaGK0HM9wfsyvoQ8hZO
         3ch+4ku4lplQ1gStUD1rT/usAomZYWcYtKbva9Qzr65I5c/4erCnZb00TdB49cBSc1Z5
         kqIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751206; x=1797356006;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g0Wnk/Yvdy+iwBOhUB/cRHfDGqSLzzeuFIy7nR1r1tQ=;
        b=mRv9eVo+HwjPrkn1Ga8Z4abeguvTxI20HnksUtN1bh63B/Pv5whlLDFtIll1FsVisx
         Z4ioYjiZXa1ylzBafe7ff5NeI8PAMsADpxw2Csk7jpF3gjaaZIjh80lylE5uato7h1iM
         /81+ksjLnXhKU8Gk05QpQa0JymYtNNZstWDEzz0T3S8REwV4/cHRz7Dy2y0C7IfbulXK
         Wh8czcgrE/c2RFc9P2yIzznJvi4vUZ9RMbiChj92yE0d0maM07i6SDyWVTYO3zkfxrlX
         7MzmJKCKnPc2RQcZlGTouyN2Jkqz28JXyRplHM28xBEIxiMg/MaqiDDLu+Yfxu0/FsD6
         QJxg==
X-Forwarded-Encrypted: i=1; AL+hErG61fjRVcaSebHjxHKM2ElL+XEfdvQ3LhYutKzZ1Fct4I2KO8VnncaBL0Pdp2+GurP3zNQOheFmX40=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+vYr8TvZ5qhmrkbDEwhEpyDmGbHpIXPRXsNkutQmi+7H4Kuv/
	rizmiBD40DxM6ZtbOlr37+7T6mVg+S+1O3lDatPl7tvb9phSN+PIWkkO16qjdx2mN+g=
X-Gm-Gg: AZFdTZeS1M1F8oJDIRCbTSNPTye3VdTEKCPz7WZlW6Ec1jJNjjPmjCuIFtVq/5168Oo
	JsCZRkP65nKl8USRDHeuoHAIvyvA8Mbvlls6jzX1E8uSKlxaPAnHWLhh0GGD0j0ea3JuX8orv1d
	UgykvYPaMMzT8NjRXoWtCkwO8JDZGKVv/2Tsm6xUoXHpvEjYGcFAWv0xHa+pxG0quEHq+W170HL
	DM3GefXOB8zLQLYSgRHA3cAOhlMz29rYNcF6l/UsFTSlUiMpPAHLkVTpF2jemMFN/gshqZcx0Ku
	Gurpigej20s1CnHfCnzBqYzolJztuMs88age9ssQ4GJBu8hJLAjVCf0ax/H/D/hAe89he9MRAOc
	XDiyAor1Bxxf5TnWyiNO4i5iczP4/w1iSSO+HAOi5IN0NE6RZgH8kQopLLk8ZJgTwR+XUHENemP
	BONpixF/usCvFfb9sZbGHI3OJ1b1LBzZRSJKHpmnP670o9AiioHRGDgolytg7qtO5kvAf4wVSkW
	jDNxAHmhBMDJ7fdGqZjIdnbpvcDZwXuY8tIqoj8hJ0dJyCVmJ5ZuqMLpvddniwxf6Jf+q29uyOF
	MwtKNUpLr4EuAJ+EkytZJUemHtR/kUxYOeeUOCd5yDt3bPtglOgzZQ0HXOE=
X-Received: by 2002:a05:600c:1986:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc0ed26b08mr587175e9.20.1796751206345;
        Tue, 08 Dec 2026 09:33:26 -0800 (PST)
Received: from winnie.home.arpa ([62.4.45.73])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5affsm418193f8f.13.2026.12.08.09.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:33:25 -0800 (PST)
From: Sergei Nizovtsev <snizovtsev@cloudlinux.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Sergei Nizovtsev <snizovtsev@cloudlinux.com>,
	linux-nfs@vger.kernel.org,
	Jeuk Kim <jeuk20.kim@samsung.com>
Subject: [PATCH 0/2] NFSv4: fix an oops on I/O to a flexfiles NFSv4.0 data server
Date: Tue,  8 Dec 2026 18:31:32 +0100
Message-ID: <20261208173257.3220930-1-snizovtsev@cloudlinux.com>
X-Mailer: git-send-email 2.56.1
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

A flexfiles layout from an NFSv4.1+ MDS can name an NFSv4.0 data
server.  Since commit 9c54afc10611 ("NFS: Move sequence slot operations
into minorversion operations", v7.0) the client then oopses in
nfs41_sequence_process() when the first READ or WRITE to that data
server completes: the request uses the sequence slot operations of the
MDS client on a slot of the data server.  This has been reachable since
commit 2b03ebbf8d5e ("NFSv4/flexfiles: fix NULL dereference for NFSv4.0
data servers", v7.3, also in 7.2.6); before that the client oopsed
earlier, in nfs4_init_ds_session().

1/2 is the fix: it sets the operations where the slot is taken.

2/2 is a cleanup on top and can be dropped: it keeps the operations in
the slot table, so that a request has no copy of its own to get wrong.
After 1/2, nfs4_init_sequence() does not use its clp argument.  I left
its 34 callers alone and can send that separately if you want it.

Tested on mainline as of 2026-12-07, commit 36727e33dc6a ("myri10ge: fix
arm64 build error"), x86_64 under virtme-ng with KASAN:

 - The reproducer below.  Without the patches it oopses on the first
   READ, or on the first WRITE when run with "write".  With 1/2, and
   with both patches, READ, WRITE and COMMIT complete through the
   NFSv4.0 data server.
 - An NFSv4.0 mount of knfsd, for the nfs4_open_confirm_done() change:
   OPEN_CONFIRM completes with 1/2 and with both patches.

Not tested: a real flexfiles server with NFSv4.0 data servers, file
layout, NFSv4.1+ data servers, CONFIG_NFS_V4_0=n.

Reproducer.  knfsd on loopback is both the MDS and the data server; it
needs python3 and no nfs-utils.  Kernel options: NFS_V4, NFS_V4_0,
PNFS_FLEXFILE_LAYOUT, NFSD_V4, NFSD_FLEXFILELAYOUT, KASAN.

  vng --run . --user root -- sh run.sh

---8<--- run.sh
#!/bin/sh
# Flexfiles layout with an NFSv4.0 data server under an NFSv4.1 MDS, all on loopback.
# Run as root in a scratch VM, next to proxy.py:  sh run.sh [read] [write]   (default: read write)
export=/tmp/pnfs/export mnt=/tmp/pnfs/mnt proxy_port=20490 never=2147483647

# knfsd, NFSv4 only, exporting a tmpfs with "pnfs" (flexfiles layouts).  No nfs-utils: the
# export caches are filled by hand.  0x22402 = insecure, no_subtree_check, fsid=, pnfs.
mkdir -p $export $mnt
mount -t tmpfs tmpfs $export
mount -t nfsd nfsd /proc/fs/nfsd
ip link set lo up
head -c 262144 /dev/zero > $export/file
printf 'nfsd 127.0.0.1 %d client\n' $never > /proc/net/rpc/auth.unix.ip/channel
printf 'client %s %d %d 65534 65534 0\n' $export $never 0x22402 > /proc/net/rpc/nfsd.export/channel
printf 'client 1 \\x00000000 %d %s\n' $never $export > /proc/net/rpc/nfsd.fh/channel
echo "-3 +4" > /proc/fs/nfsd/versions
echo 10 > /proc/fs/nfsd/nfsv4gracetime
echo "tcp 2049" > /proc/fs/nfsd/portlist
echo 4 > /proc/fs/nfsd/threads

# The MDS mount: NFSv4.1 through the proxy, which makes knfsd's NFSv3 data server an NFSv4.0 one.
python3 proxy.py $proxy_port &
sleep 1
mount -i -t nfs4 -o vers=4.1,addr=127.0.0.1,clientaddr=127.0.0.1,port=$proxy_port 127.0.0.1:/ $mnt

# I/O through the layout.  On an affected kernel the first one never returns.
[ $# -gt 0 ] || set -- read write
for operation; do
	case $operation in
	read) dd if=$mnt/file of=/dev/null bs=64k ;;
	write) dd if=/dev/zero of=$mnt/file bs=1M count=4 conv=notrunc,fsync ;;
	esac
done
grep -h 'minor version' /proc/fs/nfsd/clients/*/info
---8<--- proxy.py
#!/usr/bin/env python3
# TCP proxy between the NFSv4.1 client and knfsd, which is both the MDS and the data server.
# knfsd only offers NFSv3 data servers; the proxy changes the data server version in the
# GETDEVICEINFO reply from 3.0 to 4.0 and forwards everything else unchanged.
# usage: proxy.py LISTEN_PORT
import socket, struct, sys, threading

KNFSD = ("127.0.0.1", 2049)


def xdr_opaque(data):
    return struct.pack(">I", len(data)) + data + b"\0" * (-len(data) % 4)


# ff_device_addr4 as knfsd encodes it: one netaddr4 (knfsd itself, port 2049 = "8.1"),
# then ffda_versions<> with one entry that starts with version and minorversion.
ds_netaddr = xdr_opaque(b"tcp") + xdr_opaque(b"127.0.0.1.8.1")
DS_IS_NFSV3 = ds_netaddr + struct.pack(">III", 1, 3, 0)
DS_IS_NFSV40 = ds_netaddr + struct.pack(">III", 1, 4, 0)


def recv_exactly(sock, length):
    data = b""
    while len(data) < length:
        chunk = sock.recv(length - len(data))
        if not chunk:
            raise EOFError
        data += chunk
    return data


def forward_rpc_records(source, destination, is_reply):
    try:
        while True:
            record, last_fragment = b"", False
            while not last_fragment:
                marker = recv_exactly(source, 4)
                (word,) = struct.unpack(">I", marker)
                last_fragment = bool(word & 0x80000000)
                record += marker + recv_exactly(source, word & 0x7FFFFFFF)
            if is_reply and DS_IS_NFSV3 in record:
                record = record.replace(DS_IS_NFSV3, DS_IS_NFSV40)
                print("proxy: GETDEVICEINFO reply: data server version 3.0 -> 4.0", flush=True)
            destination.sendall(record)
    except (EOFError, OSError):
        pass


def in_background(function, *args):
    threading.Thread(target=function, args=args, daemon=True).start()


listener = socket.create_server(("127.0.0.1", int(sys.argv[1])))
while True:
    client, _ = listener.accept()
    mds = socket.create_connection(KNFSD)
    in_background(forward_rpc_records, client, mds, False)
    in_background(forward_rpc_records, mds, client, True)
---8<---

Sergei Nizovtsev (2):
  NFSv4: Set the sequence slot ops where the slot is taken
  NFSv4: Keep the sequence slot ops in the slot table

 fs/nfs/nfs40client.c    | 1 +
 fs/nfs/nfs4proc.c       | 9 ++++-----
 fs/nfs/nfs4session.c    | 1 +
 fs/nfs/nfs4session.h    | 1 +
 include/linux/nfs_xdr.h | 1 -
 5 files changed, 7 insertions(+), 6 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364 (v7.4-rc6)
-- 
2.56.1

