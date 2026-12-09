Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841490;
	b=sbyl7Fsj0LnB4WzbUPU6ylY1/gUdFcDYny9PQTnEafZIw0lDp1IdNRzicNAGy0wyn0wH
	 uBoy5M4OHInDskxgx4+J6+bFMwRP2InWp4XXmHgP6Tq8Mf9o6e2W+lZ1q9LuTVvDEGJza
	 6eBVvNIAzX6E0Q05SVOuiEUHhMJLsYACr+6FM/0eOEk/eofHXuQiixiDniVkZ+d26w1V0
	 y7gDMALsGrmUqSTlT2qaggsmadSvIqJMFt63YZDWj9fGlniANmcz35dWkorAqwB6Q5Qjn
	 NppKsB3y34WI122aGy1Eu23p1ERuxa65wP6TlHTNj14z5QquT4jJcxejdbTFVbfDFJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841490;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=YF+roiKHcCXrtec7e6MFQ2q6sNr9VUGaCPJMDvBB40U=;
	b=hYBGfssWFyyrxXCR6ez/Adj8TUR7hrsqqWViCi+avFqSZFTsIBxPrucxmKpY2i3YPa8H
	 C7f2l+2djjKNaJM88STarIahbkm7gFMPDFFLG5p7HyllWF5waSsLCkBTvsv0TZcX3eqyY
	 of286foRX7LcqtGAwds3WvZOBH/meWGKI3DHqW4ENdrq9tb2v14C0kxV8pK+FcXXCnVLP
	 ScIfiy90ZRlbKT9xqMMaYnG6kzcaJuLIx2LzJwalpqAboVZDM+rVeDX+eZPbieS3HNgOq
	 Dty4yjnid3fCN3mZz7UWo1j92kh4gJg8lrpRwjr9NP9KfGbZca4DwSPlMg6s/EiwD5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUt1Se3c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A960606A32F
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 18:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUt1Se3c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77CB11F00A07;
	Wed,  9 Dec 2026 18:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841489;
	bh=YF+roiKHcCXrtec7e6MFQ2q6sNr9VUGaCPJMDvBB40U=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=BUt1Se3c5Z/c+J4OpEvz8S/IzURx9adOo0EgCOjIx4nMUumJqdB156SlxfxEnX9iD
	 e18Mz8JMqNpbxOI3AC9GOw6UFX8x4cDwpuQP/i/29T2caoaFTTrj/BVYvpAyHHVnB9
	 8XoBkc1mSc2GfanITul8GwAjvVzHjX6I1Ls1mThVX90PIY3yg/3LW0ig1gMzQzS57j
	 CGb5MfZN5xYVthjNkdPBJChZRWxKAamRGSsrV9CvuIBH784skdz/cbLLzEeQZLGY8z
	 ZgN1JHV0sRq8mDd5lQc0J/Pgs1B47Xwr9FTmA5IPXDBn5ymJPvdyGv8zxMp5hpJDJH
	 vJPweHhuP1nGA==
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfauth.phl.internal (Postfix) with ESMTP id B5B0AF40066;
	Wed,  9 Dec 2026 13:38:08 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 09 Dec 2026 13:38:08 -0500
X-ME-Sender: <xms:EKAZa_FhhrhROkb5Rhm-kMBefA-mUYyJq1XPgA5vmPocBpNYhB2zvg>
    <xme:EKAZa3IN8XDp_m-HXi47tdoWyIQmqUjdREI2oqn7C-bWV6bFmefAz0qeeD_Gp9Xzr
    DOMTZiXJALbL745-isK5HfhjX94rVpSUstKDYYnyldAk8Ktj3gxLPA>
X-ME-Proxy-Cause: dmFkZTFV0D/I4CYFwUNwvu1kcwM6vIC5q913R3QmXE8xNIpoVMsuMc2gER1S09U2X4EeD6
    fGcSOh1s6qItKmUEpRIv3VNdRPS0ZGON66AISuqpS6Yj2J0Lp+C0bTnD9g9EQn/ClQsv+1
    0pJBEDZO6JTjk3mGZMLDqtt99NX5bbzS0w4ggyl5UYlGOEb9DlD0ELO+Fe/pQdcAn8c83f
    oCYUi7IncIzZ3n8aPKATs1D25E5+q2LTUbjCOkysfLxEAx1HtpLAE5IgVDJQFokf5AfdaH
    x4cvzwa7WxhNJ4sruzH5rx4Q5C7Tfq0b0cRBZy4pMuD83Azn+nu5imZRlLyY/bCWVqFgb0
    sM6ctSm3BbjwzNzoR6xXgui+/Wo7OvCe8QLXINpByA1qxyzdoWxau/iyMhwQrjRNTd8CA1
    +ziMFmLo7GloA50RDzwJQNDyP/JIkS8rfKNgxmMmEGFk1g/MbVli/psRZOOZd6iLEJMSzB
    CB8hQGo/VQGx7qcGLr8+Xhq2kgxBWIIiqiSqTm0U859mskx+/iFAcu3sNCJxxhTiOEhgE5
    Kn0NMRXnhOinfo5jbnQjYlRKbNPjYHFx0fc0QHE+NRlU+qnY7YfGT0Bm546XTrxdKh1Iw/
    umpZQJ/jLN9Uj7PNS/uf2NCLP/N1JuRd7QiugkZ6vrVfUn9xM5VFZ0pWzz+w
X-ME-Proxy: <xmx:EKAZa6letvxqVfk_aLLw6SUfcNlZA6ZMaxslZee-p_prGPabUnXNTQ>
    <xmx:EKAZa04l83Qv7waM148GVAPsjbmy7Bo9V89wUPnhAVv9iCCGbfbSJA>
    <xmx:EKAZazTOEKMD9kF9WAYuCk7wiKewhQG0gK-EkEC4S4-8X1_P6EvT3Q>
    <xmx:EKAZa6z7XJBL1T1QRAS6zGiaM2uTkH5ej7UtzSqLVLbF_0R4AOhhVg>
    <xmx:EKAZazoZBMDKLQ-uAf5fBZrWNGW5yI8Alpah0Nx2VhACphdUVJIHoMHs>
Feedback-ID: i20964851:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 923FDB6006E; Wed,  9 Dec 2026 13:38:08 -0500 (EST)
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
X-ThreadId: ATeFR1UjlIjg
Date: Wed, 09 Dec 2026 13:37:48 -0500
From: "Anna Schumaker" <anna@kernel.org>
To: "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>,
 "Trond Myklebust" <trondmy@kernel.org>
Cc: linux-nfs@vger.kernel.org, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>,
 "Weston Andros Adamson" <dros@primarydata.com>,
 "Mike Snitzer" <snitzer@kernel.org>
Message-Id: <c516f319-92b0-40df-846d-196b10f251ab@app.fastmail.com>
In-Reply-To: <fdb290ec-327a-4cf8-b91c-f2e8e9740602@app.fastmail.com>
References: <20261207-localio-deleg-v2-0-32ecf3eeeff1@kernel.org>
 <fdb290ec-327a-4cf8-b91c-f2e8e9740602@app.fastmail.com>
Subject: Re: [PATCH v2 0/3] LOCALIO: don't recall a localio client's own delegations
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Chuck,

On Mon, Dec 7, 2026, at 12:51 PM, Chuck Lever wrote:
> On Mon, Dec 7, 2026, at 11:36 AM, Jeff Layton wrote:
>> This fixes a legit bug noticed by sashiko, and I also did some rework
>> to make the new cache use a hashtable instead of a simple list:
>>
>> This patchset fixes an issue with localio: namely that localio opens
>> break the the client's own lease. Because that open is done from the
>> client's context, we can't rely on looking at whether it's an nfsd
>> thread.
>>
>> Thus we need to do a bit of extra tracking in the server to keep track
>> of tasks in localio. The first patch adds this. The second and third
>> patches make the localio callers in the client pass in the right info to
>> vet the lease holder and breaker.
>>
>> This is a combined client and server patchset, but most of the changes
>> are in nfsd, so this should probably go in via Chuck's tree.
>>
>> Please consider for v7.6!
>>
>> Signed-off-by: Jeff Layton <jlayton@kernel.org>
>> ---
>> Changes in v2:
>> - nfsd: track LOCALIO opens in a per-net hash keyed by task, with
>>   per-bucket locks, instead of one list under a spinlock
>> - nfsd: give the hash its own cachelines at the end of struct nfsd_net
>> - nfsd: LOCALIO opens done by nfsd threads (re-exporting a local NFS
>>   mount) override the request's client, even when no client ID is passed
>> - Link to v1: 
>> https://lore.kernel.org/r/20261204-localio-deleg-v1-0-9dcb7d24e425@kernel.org
>>
>> ---
>> Jeff Layton (3):
>>       NFSD: don't recall a LOCALIO client's own delegations
>>       NFS: tell nfsd which client a LOCALIO open is for
>>       pNFS/flexfiles: tell nfsd which client a LOCALIO data server open is for
>>
>>  fs/nfs/flexfilelayout/flexfilelayout.c |  10 ++-
>>  fs/nfs/internal.h                      |   7 +-
>>  fs/nfs/localio.c                       |  39 ++++++++--
>>  fs/nfs/pagelist.c                      |   2 +-
>>  fs/nfs/write.c                         |   3 +-
>>  fs/nfs_common/nfslocalio.c             |  13 +++-
>>  fs/nfsd/localio.c                      |  12 ++-
>>  fs/nfsd/netns.h                        |  14 ++++
>>  fs/nfsd/nfs4state.c                    | 137 ++++++++++++++++++++++++++++++++-
>>  fs/nfsd/nfsctl.c                       |   2 +
>>  fs/nfsd/nfsd.h                         |   4 +
>>  fs/nfsd/state.h                        |  26 +++++++
>>  include/linux/nfslocalio.h             |   5 +-
>>  13 files changed, 254 insertions(+), 20 deletions(-)
>
> I need an Acked-by from the NFS client maintainers if I am to take
> this series through the NFSD tree. Thanks!

These look okay to me.

Acked-by: Anna Schumaker <anna.schumaker@hammerspace.com>

Anna

>
>
> -- 
> Chuck Lever
