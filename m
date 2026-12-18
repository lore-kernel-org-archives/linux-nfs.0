Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625071;
	b=jn8rRd+K/tt4wxhFa7sWSMZdj38U746SxmYCHa9pUpuDxa4igqFaAtzk+uk+ZBMBoCSR
	 HPDlJ6kOjEPC6yZzX0FVsrkHiFtoQGwgKZEdcrAXyuH/Vpauw4Q3hwctGQ+z2KRKJ42m5
	 P9iLyOrcACEtDPyvzt0C+zAfv1PIlgUoUKjK8YYyIBbPaSEp901+HU0fHjx8OJ7KZjenq
	 pEkrbsFLUymR19SLyUIUxfONRPUoXIqPzcKrhpnmfqcj6iLwIL3W6yyJZp2urwUVt5y8j
	 CcyeZK961pFZAPJheyrvhOl7Rhy7PegVjkzMCG2kKIGgV32e/lCGCJeould7ElbAKMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625071;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=dcDc8MksfaUjksQ6pc87iBHZ5BouQZo41NHUlHzjKEQ=;
	b=28fzm66eDtFN4t7so4ZGx6Q07z1J9pA1Qr523l5XFy7ZpJiTrCZ3WXPfdkBj2hUAJMzp
	 AznK8suEcm904sEKN7Ma9aklEv6Xha+jLGp0U2qbIovCeFLfN42sSWNsbYY93IgRncsWK
	 d+9NpPprlqhgLwrw0Bt0oGo1fbjVXslQ06dLX9o+5DeB1GLv21vg3fTLp5MGhtb3aCoG9
	 RejNGYrvuP7LVKSpiCbBDRK4mc5JCkHXNjOeQBXnKfE4z9tJ5Kg6yDwFQLAwFnsSOXtP4
	 PnE+LAeAbMNR6QxVRzYhW+gj4mcWm/HZViljCYT6/FHVny0idQHnfC2oDocmakMj+cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRU+1ELC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC391606A339
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 20:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRU+1ELC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61F121F000DE;
	Fri, 18 Dec 2026 20:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625071;
	bh=dcDc8MksfaUjksQ6pc87iBHZ5BouQZo41NHUlHzjKEQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=hRU+1ELCyQX0qqi3kAgJdcrHC7Xykgai+Xu5lsNJls9by/iSrkRpNkToV23oEDCkt
	 qU0i+tzodXI91JfkmWeeoaHDEvdR7tLGoNc761Kz5agqnFQGO/YB1Vli3tfR51Gjz+
	 jEK4SRLFXInRxy76/MhMNN0WZj7JNpFK8z7u6BS+4uS2XqvBaiF3wc0tS1n8izGwIc
	 NHUM0fQvxbf9VWYWfQWhJPTm6QWP/QFGy5uBxtj+dag56mbmYuqQuk0U+TrVpghV/9
	 yw19EgvxBfEVSYU58u2QYInFTWeAITShYibjqxMNKvQo8UIL+ONqEXon4907nnnHTM
	 IDvgZJOkkhW/g==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id B882BF40069;
	Fri, 18 Dec 2026 15:17:50 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 18 Dec 2026 15:17:50 -0500
X-ME-Sender: <xms:7pQla_wOtGRF6_pT87v2ifUfvSygy6nJGUOx2H4NtiSK89oBtFbIcg>
    <xme:7pQlayGd_9k-1WokoQ_FMzOQRwpodC4y6yhafaXGVlxbn1p2CVrSgY1v5nTo3o3Mg
    U-W0FQoSUcSIqbbjiHr26mjVgqrsNJ3qlPskTo-F1apUP_x5oLCrnfU>
X-ME-Proxy-Cause: dmFkZTFI1vkmKDWjsBP2xo8wYD7cYKNmhJdFhLVzOL28ilmFa+LEG/On/21N2MEGp9I2Ju
    d32WF4k/SeiGLTDkO/tjBYAIQ2FfAQgBipw2aGsXBgNOBJOdsU2jjjcbyxADpluklAzXYJ
    xrmPDSb4kV5eyQxpC5tlJkDFd3I3d5zxiHu3Fk0wTuyJn+ZOI09gz5O2ofq6Enzny7jd9c
    VmR9QfHauUNmBoonPQElzy9OP3Bbicn8ZqFWhzbIdS/fyItcrp2qH+AmlKrcIPzFaZjCth
    CHmYuP09MQpUa2fq86P28HPqzorpvqJsf5JLfmweOw8PbIpwA9YevaQygkEg/pip7cC3W5
    s3lywCUZI9WAIHL6hRlQLNc3KCPsvd0vELasU98RVv5rhX8unJaljPpJVf+wca3j9Zvrpz
    hFY6PVYNt+RGlxVfhCV0FXcIbAWsvsz6Nvh+XUGbHFcT/6uNJaJ6IGdlIxAw1Gsu/PKJS4
    xPsWr7Mpd57+OIaaDZReqYoytXvgT4RPzIDjx9sShaKvoRPQpgpbuXEUrLBvg8y7h1J515
    kkW0ethAkEPCwvKBBgZ8E1VMcHwcdcfsrBYN13rX/4LlmhrfgteOJeZ5WsA/MK7Z2C8W/4
    QgRxHAKpY3hYpc76KabL2FwCRCHEAWvXh9OjEG6wiz4eLMKfnDp4KA+jraqw
X-ME-Proxy: <xmx:7pQlaxTz_c416v0-jqHuFVXqydHn7EWlhF3yFt2D-fEopf4ZR_1lHQ>
    <xmx:7pQla3VewDDQVsBQ_qm4PD71RClm9ewNkKv4KilOZ4-XwygWKEraVA>
    <xmx:7pQla7SOR5Q31-3U5ux6ShlmfUKCmSYthIqAzZGcGUrE8SDoX5CGTQ>
    <xmx:7pQla_17EkPdIqk79jFateAfK-zmlh3XVcJ4Swerz5NO3qM6Y2WePw>
    <xmx:7pQla7fwnTmn-54auaYPnkZerEXDGz81bGT-3QOd-1c2k4VOMXqY-Owx>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id A4E1E780075; Fri, 18 Dec 2026 15:17:50 -0500 (EST)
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
X-ThreadId: A8pELqifJ9AJ
Date: Fri, 18 Dec 2026 15:17:30 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Shuah Khan" <shuah@kernel.org>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <715089f3-8339-49f3-8595-d1a3c8828bad@slotpi15m67>
In-Reply-To: <20261218-delegts-wt-v4-11-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
 <20261218-delegts-wt-v4-11-850eb03f1667@kernel.org>
Subject: Re: [PATCH v4 11/13] nfsd: recall a timestamp delegation before its holder's
 plain time set
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 07:58:16 -0500, Jeff Layton wrote:
> diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c

> +		if (!deleg_bits &&
> +		    (setattr->sa_iattr.ia_valid & (ATTR_ATIME | ATTR_MTIME)) &&
> +		    nfsd4_deleg_present(inode) &&
> +		    nfsd4_may_set_times(rqstp, &cstate->current_fh,
> +					setattr->sa_iattr.ia_valid) &&
> +		    nfsd4_recall_own_deleg_times(cstate->clp, inode) &&
> +		    !nfsd_wait_for_delegreturn(rqstp, inode)) {
> +			status = nfserr_jukebox;
> +			goto out;
> +		}

Can a SETATTR of delegated times that passed its stateid check before
the DELEGRETURN still apply its older times after this set, since
nfsd4_deleg_set_times() doesn't recheck delegation_hashed() under
inode_lock? Can an OPEN from the same client also be granted a new
timestamp delegation between the unlocked nfsd4_deleg_present() check
and the inode_lock in nfsd_setattr(), so that the set goes through
without a recall?


> diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c

> +		if (!READ_ONCE(dp->dl_time))
> +			nfsd_break_deleg_cb(fl);
> +		found = true;
> +		break;

When the backchannel is down, nfsd4_run_cb_work() destroys the recall
before nfsd4_cb_recall_prepare() can set dl_time, so the laundromat
never revokes the delegation. Does the holder's SETATTR, which used to
succeed, then get NFS4ERR_DELAY on every retry until the client
restores its backchannel?


-- 
Chuck Lever
