Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761897;
	b=kur3APQ16XxA13chDV/UNWgMyfeCecPm/F3BSkIsBHDmajzxDd72bJ1R9eGps7inTB9/
	 xPktFIvPGyzNzcDJyyTdAsxt4yh0XfPOVY7yoSTIJP+ITiyDbUF7mCpb7T6LG8/V9sYjn
	 94mGXhVbW1R5FR6uWBgNU5Uee5dWh4xYTjPY4njKC1XHyzVy/1Ksq6UpYvg0V8Dad4xmY
	 239tWRz5AymxPn3I5bm1d8VZNTRNyW4ludxT9DczD0HZ2bhRRZz/RfvtbFGlzTFhGh42q
	 KWIJ9+rJHYr0+XYBBusgvB2/Peie2E/55KyuQ3nwSNVUpEq/7sqSsF0WaNK3k6+oN+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761897;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lfNrb9P99jFsonSpv2wQ/YJqsbMaxjD7OIYU4xLUf04=;
	b=gybg/gbuhVE4BtZXYAPiy8j09AqGefEIwHW6m8Q9lZf8nnOUixFiMnz2Z0dctKDH8Qky
	 OwXz3YQcfuD+zIB0U4mMh3TN+srm+Ij5YTB/jFKrrdSFOax4O762l50VJsANENd1WrHoD
	 fMnq9ZwyazpnpHSx1CEw7SvoytTlWOXv5293B8RX4ixBnH3aZK9B2CI36fj0Q57rGxt9W
	 JbNNIpMp0P+8Csag+QiqgG8f+eNQyH72jQ0saY23zAq9H0pnd3oOK1qS9UsTXrkpN+0l7
	 1FCGCjvN+yQ+EUoxsGqOYkV7/gor/tsbxkQzOiWk8gCq9DnsDDVVWNKNZvZwNkwZB5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFJS8fIC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB78606A31D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 20:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFJS8fIC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 066FE1F00936;
	Tue,  8 Dec 2026 20:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761897;
	bh=lfNrb9P99jFsonSpv2wQ/YJqsbMaxjD7OIYU4xLUf04=;
	h=From:Subject:Date:To:Cc;
	b=GFJS8fICdxoQ8xdWtoU8GSJca/ev1CT6Mzzp5LEWXTBhwk5cj0/Lq4Hgu/2EvZH6p
	 91Z0fuObg4XwnUMezz6KRobi8GvXM0Ocuk8TBBjL12gvo0Ff0ZSyjScBUIiapY4Hxp
	 CmZYONp4MSRkK4ZP5cNm1opRmApilhiHocWnMyEfbnTVaELyR3h+CzAxrJsW+Abkn+
	 ITBR9meEUoPDov0Aaaaj7Ch4dynoGUl2teE4FlvJsQIGoTjA1v+kLa+IylxmH+1PU2
	 86TO01NRpzq691c1+PqHm3eBtwmleT/lfYTzRit6T/UTlLZwSHj/MfuON1eDgTY7/T
	 UWFJ99Y3k3D+g==
From: Chuck Lever <cel@kernel.org>
Subject: [PATCH RFC 0/2] SUNRPC: Hold GSS Calls until the sequence window
 has room
Date: Tue, 08 Dec 2026 15:31:25 -0500
Message-Id: <20261208-gss-seq-span-v1-0-9bf00a000368@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1JmbTBpqVi3Qg/gVlxM4piOYFpnq
 gildzfR5Xv8/xZQEiaFQ7WA0JuVx5TBbSoIA6ZIhq+Zobb1ztV2b6KqUXoanTAZcp21TdO1vkX
 Il0noxp9f7gyn/giXv9SXv1OYS6jMPCoZL5jCUNQoHDltH6gzCazrF5c+mXCVAAAA
X-Change-ID: 20261208-gss-seq-span-e19003395b5a
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3307; i=cel@kernel.org;
 h=from:subject:message-id; bh=gd6J+bybwZO550hStVTzmT/kJjxaNEQ3nH/MzIX6X5o=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrGGkhNN5OfrN9nX2DQ4Ya2/y9AfXMmX74bEDO+
 8wGAASue4+JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxhpIQAKCRAzarMzb2Z/
 l95aEAC6LyQibgYPKFP8XghPAPbaJXXeG2cx658WKI+a8ex6KndK0TJaR0F5Dwzmwg8NeOUQJAf
 8H8aacXEE5PoC5yuXRZqBrdgmKvFHZ6JEUategDczRAeDDDZSAlax5eVicg5L2cwr9AsaE6ubPV
 RJYglqy9NiBtD9BC0TVQU20xIMfZB77KgDEEbtTywnUZgL3yZMkEW3r7L1ZwoCyk97N16oSKmHY
 JNs4mSQIe61wUXfRgeRBR8VdWNER/CNYTjeoz6p1ufwH0RFBJVmKRQYLm2PUDdOWbPuXCBa1hW5
 GZDucfgYrH65lO6F9i0kbzDG+eX3bQeWNPhI65po2pKscBwQj5eKyGR3w0koiQZ0EAJXR1T+R1A
 mxpfcDUz9pnINfhZhdMjceWFAsZPScbJKomwnZD4YrRqFsnSmjkSGw3ceenY0/2IZn3JlIsLglZ
 lyiuNwIB0mbtIxN/S+lrdVzUt5nSrYVsoPxI7x1qtBdhW7ZDScnE1ddv9xU7mxKWlq4QsuXUmnC
 pV9H4X/j8CAYbJpt8FReMkC/3aTLqsvL0M4kR8+GKfuL0fDZZlaLmDKsoRwpDbRa8mW4P26rZZ/
 fteGXfsxBJ6o+3HtPcZypFV280k6pB6yjWExQWwX6yRVRLlhg/1Wzt0NR/yFo9bZQB5nkltJrJm
 G33RG7904nda/iQ==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

An RPCSEC_GSS service is required to silently discard a request whose
sequence number has fallen below its sequence window (see RFC 2203
Section 5.3.3.1). NFSD additionally closes the connection because
several existing client implementations rely on that signal to
detect the lost message.

The Linux RPC client assigns the GSS sequence number when it encodes
a Call. Later Calls can transmit ahead of an earlier Call, so a busy
krb5p mount (especially with nconnect) regularly sends requests that
NFSD needs to drop. Connection loss has its risks, and this behavior
makes such loss frequent.

Once this series is applied, the Linux client blocks when the next
GSS sequence number to be assigned would exceed the lowest sequence
number that is still pending. This approach completely addresses the
under-run.

Since this fix sits in the client's encode path, I'd like to know
whether this is a sensible general approach.

The GSS sequence number cannot be chosen at transmit time because
the GSS checksum or wrap token computed during encoding covers that
number. Instead, call_encode() now waits until the next number is
within the sequence window of the oldest number on the GSS context
still awaiting a reply. Every GSS Call gains a new sleep point, soft
ones included. A waiting task gives back its congestion credit so
the request holding the oldest number can still transmit.

The wait is bounded by the retransmit timeout of the request holding
the oldest number. Past that deadline, gss_reserve_seqno() stops
tracking the number. A copy of that request already in flight can
still arrive below the window, and NFSD then closes the connection.

The GSS context now embeds an rpc_wait_queue whose tasks sleep with a
timeout. rpc_destroy_wait_queue() can sleep, so the context has to be
freed in process context rather than from an RCU callback (patch 1).

This series is independent of "SUNRPC: Fix a stale RPC GSS Reply
match and two decode bugs", which fixes EIO failures that follow the
disconnects. Both series add fields at the same spot in struct
rpc_rqst, so whichever applies second needs a trivial merge conflict
resolution.

https://patch.msgid.link/20261205-gss-stale-reply-v2-0-c9e745261524@kernel.org

Tested with krb5p and nconnect=4 against NFSD on v7.4-rc5, with an
earlier version of the gss-stale-reply series applied underneath. In a
240 second run, none of 4.2 million window checks asked for a
re-encode, and no request timed out. The v7.4-rc6 rebase posted here
has been build-tested only.

---
Chuck Lever (2):
      SUNRPC: Free GSS contexts from a workqueue
      SUNRPC: Keep GSS requests inside the sequence window

 include/linux/sunrpc/auth.h     |   6 ++
 include/linux/sunrpc/auth_gss.h |   5 +-
 include/linux/sunrpc/xprt.h     |   4 ++
 include/trace/events/rpcgss.h   |  12 +++-
 net/sunrpc/auth.c               |  59 ++++++++++++++++
 net/sunrpc/auth_gss/auth_gss.c  | 150 +++++++++++++++++++++++++++++++++++++---
 net/sunrpc/clnt.c               |   7 ++
 net/sunrpc/xprt.c               |  29 ++++++++
 8 files changed, 262 insertions(+), 10 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261208-gss-seq-span-e19003395b5a

Best regards,
--  
Chuck Lever

