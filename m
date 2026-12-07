Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665914;
	b=nb2smZvYUEVEHf/qxWrQyS6jTt/0A4+OsaUb2LY1gprJrongGEFlCL1KOwDUD00Rd2kj
	 4wV7o3d5VbS0wn/7aSrSfncOtcK6P+mBdynVIRvEbEurk1DDTigJkmwUq61NMUUqnjyce
	 +8WWZNVMCsTKz39q3XwGHP4kuXeM9B1LFyeKOyAMMa6lpo+k8dVsRSBy/c1HTqIjBdWMw
	 PQdUGqWOZYz36ukQHGtHOtiOJRaDYQZP29z0+ZFHBU5GIEuagwlb+Ia/Pe0CY/zd6Aw37
	 m7prELjCQbLQsBa4RhgArHLkxtScb58oNrgfhbZfhS2I2cRUIu6D+lLSK1mJt7qUKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665914;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=zhri7VsWftAPFRMWHzoR8G03ieicvTD60FBrimRoa0M=;
	b=vqev72on2Vf3y4ihXbT/PZREceeb8PNt08aLWDMiY/ZgzYn06LTt1jFwbJ+oMtWEcsxc
	 m9KmK7Km4Q5YCX77Bz2I1VvFXCHOKHu4M0f7FrxqYNMmy1mL+YJ59e4wb1JxeAj6pakoZ
	 RgrYYr/cZRdfmyjgMpgkLAhZto9c5SpQfXkxGxEe1OAB9a4b8xLruQ1Tj6uWIVtsg01EE
	 6s1DxI9U1PqBYswTebarYh/dTYfjY9p3kdMxGtzXE4mJMlIqruuvO+YmrV4QpV6k5ZyU6
	 z7NnhtivB7y4MqU5rPvAFtE+rQdnEKYNNZ+7K/pFvnTZy+4IM8T6fd/ZN+cE0pbhQbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVKdbrFU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4BE606A33E
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 17:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVKdbrFU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E3BA1F00A12;
	Mon,  7 Dec 2026 17:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665914;
	bh=zhri7VsWftAPFRMWHzoR8G03ieicvTD60FBrimRoa0M=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=mVKdbrFUEuR86wKV5jF3zQ0EYDN1Y9+c9lhGwgqugFb5nRx3N8BV+JQ5M2GBwpKky
	 5G3m5rkuLbXHo6hnE5OzloMZhFWJwRDzUrukSUGDeiLbphWBBzwhX4vjrCIkalWUBP
	 19d9dwCyrc57++ApsLa9FvUcbunowpi/vEU8AyTtOTto2yIu3o0obfs0g7p+j86LGk
	 fTObHkWc1jdpbEInxEb5uopzXWIX6vgdQgwe2iriPndeQK4A5GzG98PMHHauOICzWA
	 2k+UzuPMXbVVsXufnpGh84w7y4usSYeH6aSl8lO04fTa4chzog8gb1H56zVvfS8gFU
	 w8Qwz9CzGCwZg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 9B9AFF40066;
	Mon,  7 Dec 2026 12:51:53 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Mon, 07 Dec 2026 12:51:53 -0500
X-ME-Sender: <xms:OfIWa7KYLlJDNGUqkHDk5izHXBvZgfg4wf57mf7NjHDtNF5Wj51Owg>
    <xme:OfIWa5_DrdZ14YwCyE25M5xDmvmB9Vl3qMZmuJyi8kv59iSFXYL2Y2KBuLOZxMGBX
    xzusk7p6Ubrd1y0ZRX4cdHLXRrYDkBpb-MMjWU0V5VVKBM4FRS20GZS>
X-ME-Proxy-Cause: dmFkZTGopPh2nyPfVz/llYPM3MmrHcJ676e8ciCTzDHEQo22UkCauBgTm5tJf4+TRbFbSe
    b6WfsPQGmFhgKh7wjWP7aczvYyrrGiP2e6TGdTB9BOcxl1OHcautm42hIPtNZpU7z2NcVv
    jvpSOmxWZoBomS4BtLcd73WHBoC0TpdTtDcJ2q/PZ2N2SA3vYqrStJkABfHaMPSmmpPIMk
    ov7vRlfFKchIG+r9J6b429yGpgwWAKFNqw5yjd5MOTD9uLFAi69oLDdhxgNC18/0VrchBT
    5QcE0eC2Q/ATeeffM/00NKsHyAHOfe0gid6+pscjhzfonoQ1VoN6rPYu1UrkGbXi2HUpTN
    oFrZjG5E5p1UcM/5UDG5gBCT50vV8MNqHRxEorIY2lBHXYmr2j53zVChbZpbDw1ssJj13Z
    NbiUMcD2Xxn4i/spKLhAWXeJZ4PTpKg79dbRevAJ2pl/jQU5pBYDhqRy+ynZugyomwVc8f
    ZJfEzxw3hgqOExFbZjPVHaMvhNr8Bud2rch2i1J5lr/2iYz6JI0K4lb+6VnWHFJKPY7Q2V
    Ct50TRS2UAVZTDP/ByMLF1xO6qi16SfeNCiz8o7o0A0RmtbStIyB45SqTmTAthIqu/hC+a
    Traqx1bzJyKpnbpFSWIOaYKs7wdQ49d+MSjQ513GAsfUVTlctAMujjo2xYHw
X-ME-Proxy: <xmx:OfIWa2q-0RNfFfoEH9lwTASjNdd-4Xn0PVSWUQWMlP1ZYMr8NsXuag>
    <xmx:OfIWa3tQjoeYK5gVzpMOM21nZK5tY2XxFxqFpyKF-DxVtspskH0zkg>
    <xmx:OfIWa12eaMsFH4t1UfZBxG4idjwv1Qk9YDbLwJEAohkq4NQQksOCwg>
    <xmx:OfIWayFzkRZrgWFoHIhI7_CYhHWsPQoIuVBPNi4zrsqiCi_W9g2ywA>
    <xmx:OfIWawsUip23OJRgDBabD5Pouxz7IHod9jlmiJECXdzZlkAYUD0c58XB>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 76F5A780070; Mon,  7 Dec 2026 12:51:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AxZma4pDPl1g
Date: Mon, 07 Dec 2026 12:51:33 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>,
 "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>,
 "Weston Andros Adamson" <dros@primarydata.com>,
 "Mike Snitzer" <snitzer@kernel.org>
Message-Id: <fdb290ec-327a-4cf8-b91c-f2e8e9740602@app.fastmail.com>
In-Reply-To: <20261207-localio-deleg-v2-0-32ecf3eeeff1@kernel.org>
References: <20261207-localio-deleg-v2-0-32ecf3eeeff1@kernel.org>
Subject: Re: [PATCH v2 0/3] LOCALIO: don't recall a localio client's own delegations
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Mon, Dec 7, 2026, at 11:36 AM, Jeff Layton wrote:
> This fixes a legit bug noticed by sashiko, and I also did some rework
> to make the new cache use a hashtable instead of a simple list:
>
> This patchset fixes an issue with localio: namely that localio opens
> break the the client's own lease. Because that open is done from the
> client's context, we can't rely on looking at whether it's an nfsd
> thread.
>
> Thus we need to do a bit of extra tracking in the server to keep track
> of tasks in localio. The first patch adds this. The second and third
> patches make the localio callers in the client pass in the right info to
> vet the lease holder and breaker.
>
> This is a combined client and server patchset, but most of the changes
> are in nfsd, so this should probably go in via Chuck's tree.
>
> Please consider for v7.6!
>
> Signed-off-by: Jeff Layton <jlayton@kernel.org>
> ---
> Changes in v2:
> - nfsd: track LOCALIO opens in a per-net hash keyed by task, with
>   per-bucket locks, instead of one list under a spinlock
> - nfsd: give the hash its own cachelines at the end of struct nfsd_net
> - nfsd: LOCALIO opens done by nfsd threads (re-exporting a local NFS
>   mount) override the request's client, even when no client ID is passed
> - Link to v1: 
> https://lore.kernel.org/r/20261204-localio-deleg-v1-0-9dcb7d24e425@kernel.org
>
> ---
> Jeff Layton (3):
>       NFSD: don't recall a LOCALIO client's own delegations
>       NFS: tell nfsd which client a LOCALIO open is for
>       pNFS/flexfiles: tell nfsd which client a LOCALIO data server open is for
>
>  fs/nfs/flexfilelayout/flexfilelayout.c |  10 ++-
>  fs/nfs/internal.h                      |   7 +-
>  fs/nfs/localio.c                       |  39 ++++++++--
>  fs/nfs/pagelist.c                      |   2 +-
>  fs/nfs/write.c                         |   3 +-
>  fs/nfs_common/nfslocalio.c             |  13 +++-
>  fs/nfsd/localio.c                      |  12 ++-
>  fs/nfsd/netns.h                        |  14 ++++
>  fs/nfsd/nfs4state.c                    | 137 ++++++++++++++++++++++++++++++++-
>  fs/nfsd/nfsctl.c                       |   2 +
>  fs/nfsd/nfsd.h                         |   4 +
>  fs/nfsd/state.h                        |  26 +++++++
>  include/linux/nfslocalio.h             |   5 +-
>  13 files changed, 254 insertions(+), 20 deletions(-)

I need an Acked-by from the NFS client maintainers if I am to take
this series through the NFSD tree. Thanks!


-- 
Chuck Lever
