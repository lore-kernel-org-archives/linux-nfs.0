Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798261514;
	b=ODTjzg46QzFvZbbeyA947sxaFcAMReoJeW01lzRByQl4GGNk/03DHF3VtsCIX724/TfV
	 k++Hfhg4IN1pY156iEGjhuaA5n+Ac8+5NE7YZeCWO9UFJPZUYzpQIZAV5nVhjW1bbgmqb
	 u/7WFCcB7a2GjHzomgSM3gNQAU99vtIYehCAcW7ojwafdx/i9n04lzWUx92CfQSLnAhCy
	 hn+h53E8UkyeBETBew6mOgB8lQhGNoOlmW+t38amsnBOv9zaxICrPLxXOnFsAeV2acfRF
	 Z1JdLux4fk7ecmcoM+y6SEta/Nla0ifVvMvYj+VITHllqq1wWAV8mcKpnw0bZlKoigw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Zz9sNf9Dr4osunePiXLOlw2VT61MiwRmUW6px9FUt0=;
	b=aQVJHwdlxspz1+YocA18QQwQ951I5RMssLr6VGL/ePiZ+8gHzPNarudYV0Cs8bO+rCwl
	 ixWcpBEwg8THvA2e2+FzKtbYbCcV2ttvakORRpfenk1JRIYvQ8UCaag8VCAU6DK0+kyzt
	 fG7FsNHbtZWlU76Ax70lME/eo9dAM7rnZlv7stKV4FuSyhwK6l0OxzcynpHH6dodXISpR
	 QxTLryL+2OWN4dxns9mJvJ2tD1zIBARW4Ub7KRuqqoBPJdNOK8pl6PuCmFqE9BM833xZt
	 MeZfdGB5KIr7T+ch5Ka1DZ7rrBI5Jo8Fg4XMrHu9P90kuTZe4F2Ki7wu+EWCcyRyrQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=har.mn;
	spf=pass smtp.mailfrom=har.mn;
	dkim=pass header.d=har.mn header.i=@har.mn header.a=rsa-sha256 header.s=google header.b=lCgmQk9U;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606B5606A31A
	for <linux-nfs@vger.kernel.org>; Sat, 26 Dec 2026 05:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 606B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=har.mn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=har.mn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=har.mn header.i=@har.mn header.a=rsa-sha256 header.s=google header.b=lCgmQk9U
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8965738eec.0
        for <linux-nfs@vger.kernel.org>; Fri, 25 Dec 2026 21:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=har.mn; s=google; t=1798261513; x=1798866313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Zz9sNf9Dr4osunePiXLOlw2VT61MiwRmUW6px9FUt0=;
        b=lCgmQk9UZmMknf91UHB9g+R8Rf3g/JW2P3YbaNQT7tn+kPV+GUnIHyjdx6TWFOWyjg
         jtyaRXcgK6G0ZyN2K9dO/kvWFEV/cTzLAV3MDsu6bZafsQrAx5b9UIe9IF1cx4NjHefS
         3ugjXhNJtKiYfSqyiAxRQ2UwJjTYm8hL+utXjnWAVGApvR2HiGIzQVtheK6HtSCjPa8i
         EXchU7nYwdWawA3a00R4B8yzyq83Pu4qXNH7SXfIu8kpd2EitN28sEmEGjby/S2M6yTf
         hJBzeFrwuB9pS9Ky9x/0edKUGC0/wTNmf34O3Ba+cnR5O+NZIP1PIPaxopH7A9nW3fWU
         brpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798261513; x=1798866313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Zz9sNf9Dr4osunePiXLOlw2VT61MiwRmUW6px9FUt0=;
        b=DoaW6vTBB9SyCHWWxqixAJP9HQDuuLYJhHrm2xWA2E7/3r4gdis0vH+s3paxyYpCiM
         Kr7ruEvbChdGLd+o5r0enMJRXTt0Nm+6xQyWZH/T8D4hzzt87bvcufO9aGwL/T5TiWyl
         OhX4OoOA4xRaIYfiK5WJIJbB23xWcORqzQC9NXUIGVsRQNygx3C6NVpACAOQALnoRcHf
         uMxsqX/1JXku6Q999PlQXtc8yxgq+I/MzZlAEB50N7REgQmm/NZcBjmVYnQ1mD1dCeqv
         KDvbh5TyfwSHr+5puzgu8mD9z410ePi8GYUS9FbLK9LLgbW6rSPtZpl1vuibLHxRXtb9
         vsXA==
X-Forwarded-Encrypted: i=1; AL+hErGegpXMD37S5DRGm3eJXCZfiV1ja40lBs3mNlhBhbed4FTGkV1L1KrV4Uf2V+32Ar4zuL2iubRSKW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT+/8ISUmujlqbS0GNnKRsBx5D0db/xq5XVgaXCQvx16HAiluu
	G8zFVTuA4OKruTvF4EXfzi7cu2nzg/31rnim6YTA9y6aHRpXC8zt68lriz/ZBy0LWw==
X-Gm-Gg: AZFdTZeXMnNWeLy6U1e73jesNq/84KSdIsfAd+jI9sxaEeXrsXKvhcoeQfSWqQ0isCz
	IYZTWEaFhcpT2UNIzxdOo+Bckm9M8eGJ7pe/sne8oDn2K05v4yl6yKmiNstDjShwxP4T3lCC2jD
	4XrdDpLR5F6rJzc3UD86Ab1BCmiXdin0mNNgNgCnF7LPpMEKg1sW0caeO4S5uRonmMzC1ZoexU9
	Y5Ro4hJAZPvSwJryzOa6E1INevCSrRuPsBzAjtzay5+lfj1gQ7so8tp4LootoQWInBZq5Sb9fBb
	ZskynS7AKu8XgmPKiisZ7CsnlqdysDhk3ScFzS7VyzV2sl2HfCxK9uxNOTA8V0UEw/c7+tm4C0/
	QYsbrEKtGO4vGJ543TT3Id3NnrKPvQMLuDXIaSXSj4PTMRUPB2BIFk1VbDI+QAQHp4t3UJg0b8V
	zfBiQHgQaOCl99whX2p+PR7fbCy6sew+dsUVGUF2//0RvX/tLje9ma2JYIp1SHyR0Tay1AbzlPl
	xSz0lGaQNAsfz0zg6EOryAxAKgBEd5GxBOZpbQog/UqwbCqIi/xD9wByM1QPJ2qFQt36C0KFOTy
	WbQcrScQoljwVRZB8PN5KyJpuMdO6wcWH/iI1ag8ycECLhnNyLtydd4OdNq168SxfX8kH1CXH07
	pfg==
X-Received: by 2002:a05:7300:df02:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38b278d1e50mr17889170eec.17.1798261513401;
        Fri, 25 Dec 2026 21:05:13 -0800 (PST)
Received: from zeniba.local (c-76-132-108-20.hsd1.ca.comcast.net. [76.132.108.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm36141580eec.16.2026.12.25.21.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:05:13 -0800 (PST)
From: Russell Harmon <russ@har.mn>
To: George Vernon <george.vernon@canonical.com>
Cc: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] NFSv4: Apply attributes before installing a directory delegation
Date: Fri, 25 Dec 2026 21:05:11 -0800
Message-ID: <20261226050511.4147757-1-russ@har.mn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208174649.207365-1-george.vernon@canonical.com>
References: <20261208174649.207365-1-george.vernon@canonical.com>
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

I hit the same bug on v7.3.9, and your patch fixes it there. Mainline and
v7.3.11 still have the old order.

The script below needs one machine: knfsd and a loopback NFSv4.2 mount. The
client lists a directory and looks up three names. The server then gives one
name to another file, removes one and creates one. The client does a statx
with AT_STATX_FORCE_SYNC on the directory and looks the names up again.

v7.3.9:
  a: server 7535, client 7528  <- not the server's
  gone: server none, client 7529  <- not the server's
  new: server 7537, client none  <- not the server's

v7.3.9 with the patch:
  a: server 7535, client 7535
  gone: server none, client none
  new: server 7537, client 7537

So it isn't only negative dentries: a removed name still resolves, and a
replaced name resolves to the old file. After a change to a directory of 600
files, a listing left 273 names with the old file; with the patch, none.

While the client holds the delegation and nothing changes, repeated statx,
listings and lookups still send no request with the patch.

It also seems there is a possible delegation leak, but unrelated to this bug:
if nfs_refresh_inode() fails (-ESTALE, when the fileid or the type changed),
the delegation that the server granted is neither recorded nor returned, so
the server keeps it for a client that doesn't know it has it.
nfs_inode_set_delegation() returns it with nfs4_proc_delegreturn() when its
own allocation fails. I only read this path, I did not test it.

Tested-by: Russell Harmon <russ@har.mn>

The tests were written with the help of an AI assistant (Claude).

#!/bin/sh
# Does the Linux NFS client keep the old names of a directory after the server
# changed it? Run as root with an NFS server running and a client of Linux 6.19
# or later (directory delegations). Prints "right" (exit 0) if the client has
# the server's names, "wrong" (exit 1) if it has the old ones; exit 2: no setup.
set -eu

parent=${TMPDIR:-/var/tmp}
server=$(mktemp -d "$parent/names-server.XXXXXX")
client=$(mktemp -d "$parent/names-client.XXXXXX")
chmod 755 "$server"

cleanup() {
	umount "$client" 2>/dev/null || true
	exportfs -u "127.0.0.1:$server" 2>/dev/null || true
	rmdir "$client" 2>/dev/null || true
	rm -rf "$server"
}
trap cleanup EXIT

die() {
	echo "$*" >&2
	exit 2
}

# The inode number of $1, or "none".
inode() {
	stat -c %i "$1" 2>/dev/null || echo none
}

mkdir "$server/d"
touch "$server/d/a" "$server/d/gone"
exportfs -o rw,sync,no_subtree_check,no_root_squash,fsid=4242 \
	"127.0.0.1:$server" || die "exportfs failed"
mount -t nfs4 -o vers=4.2 "127.0.0.1:$server" "$client" || die "mount failed"
dir="$client/d"

# The client lists the directory (its names, and its permission, which makes
# it ask for a directory delegation with its next GETATTR) and looks up "a",
# "gone" and "new", of which "new" is not there.
ls "$dir" >/dev/null
inode "$dir/a" >/dev/null
inode "$dir/gone" >/dev/null
inode "$dir/new" >/dev/null

# The server gives "a" to another file, removes "gone" and makes "new".
mv "$server/d/a" "$server/d/first"
touch "$server/d/a" "$server/d/new"
rm "$server/d/gone"

# The client asks the server about the directory (stat --cached=never is
# statx with AT_STATX_FORCE_SYNC, so it does not depend on a timeout). The
# GETATTR is the one that can bring the delegation.
stat --cached=never "$dir" >/dev/null || die "stat --cached=never failed"

echo "kernel $(uname -r), directory_delegations=$(
	cat /sys/module/nfsv4/parameters/directory_delegations 2>/dev/null ||
		echo absent)"
status=0
for name in a gone new; do
	there=$(inode "$server/d/$name")
	here=$(inode "$dir/$name")
	if [ "$here" = "$there" ]; then
		echo "$name: server $there, client $here"
	else
		echo "$name: server $there, client $here  <- not the server's"
		status=1
	fi
done
if [ "$status" = 0 ]; then
	echo right
else
	echo wrong
fi
exit "$status"
