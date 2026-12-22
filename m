Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967312;
	b=rsIYsT7GzGyZgA6l4l2kfNl+ScYHmMYwhKCeTYi0ViFVRf1zdMyYmqXHfmMFDO17sjzn
	 4lyMBtoqUHCBIA+BjNQ5/M6YqMPHovfgV6UcmmkZLMt9ThAKkIpGM1HbFKdTUc7By6L/4
	 gPZOM/1oeuXD7vlLMTYU8J6kIUtPGDV/cb5bSVUAIADH56CFettHvKxbeoJ4JcUMhNg8y
	 87h4AjSHvo81m4R+cuEHcflTq7Q56Q52hTzn0RJQp2Ye07z7ZGPFmTQcQNq6RgYNskm96
	 qkBQagITzLC9XMAR/h6moBIUawgrn+kFUm6TMzEJChIFxVHxJefzirXeEXEUbvHMChw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967312;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a5t168QFZ6xPD6iFmthLU3chyvZlCFOhIRjPLo2NHJM=;
	b=lFiuFzh8SKxqv21P0e3CnU65tme1ioSOczgwaEWB0ZttRyoOIiwQxntgUTi8GDRFlb58
	 rVxbe8x2u6TOBI5y5wNZ7s6oONXT+qN1xZRYE8rL0UIXSazZDASCCeOsM42/9PXqHfMBG
	 MOZkBLcsjvVK3chWHn/yW/drXW2Nsrte0HNsfWTninQ5XH3PYj/v/4q21cpLca5PpPvHV
	 kO48JvJ5NkiaXZZ+R9UgXQYk/UDTwd4mWzFpMOV2OfVu/B+otFz4WLRr+zea4v3ntLok3
	 iwsuaPE6BFGf8Jb3es0ywOILT/hbWpE4Hc18OOLloAZN1j2LV5rfuvwR0yuEGB0Tltg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0DTOyxm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8022606A334
	for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 19:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0DTOyxm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E821A1F000DA;
	Tue, 22 Dec 2026 19:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967312;
	bh=a5t168QFZ6xPD6iFmthLU3chyvZlCFOhIRjPLo2NHJM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q0DTOyxmnLzI79QoCLCyIEyXaPn5Quh2vWcj2U171bkaHTo9gS8K8tD2ZLplPliee
	 evNsCUXjm96F0Yi7hMjKKTEYAXXF/Y4cyoHwBTBKWA1gDud5H4d5mGSVdBbV8iSEO7
	 mp0nqHuqZJ8Czw7Kp7d8r1BxBLY45AIFSG/hXQWqvEAJ/UAoq0bKnjK68wvmmopzIT
	 FikwgqG71XqPmV+3VmYut/MHVG06TE5lwtBhDR2WycG91xganbOWutrCprE+0URef8
	 vB8RyDOpNJA9CUIgkFZrKGFRMA/131RJyvofJ+5cUXhvbkyJPCLDf7xgebolM4BvEk
	 wJtIu4nwcGqwg==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Dominik Maier <dmnk@google.com>
Cc: linux-nfs@vger.kernel.org,
	dmnk+artist@google.com
Subject: Re: [PATCH v4 0/2] nfsd: enforce search permission on directory delegations
Date: Tue, 22 Dec 2026 14:21:48 -0500
Message-ID: <179796728222.696345.8146346149488265032.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216135204.22245-1-dmnk@google.com>
References: <20261216135204.22245-1-dmnk@google.com>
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
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026 14:52:01 +0100, Dominik Maier wrote:
> Clients can currently acquire NFSv4.1 directory delegations on
> directories they can read but not search, receiving child filehandles in
> CB_NOTIFY despite LOOKUP failing with NFS4ERR_ACCESS.
> 
> Patch 1 declines directory delegations with GDD4_UNAVAIL on nfserr_acces
> and nfserr_perm via a shared out_unavail label so compound PUTFH +
> GET_DIR_DELEGATION + GETATTR requests continue to succeed, while
> returning non-directory and stale-filehandle errors directly. Patch 2
> enforces search permission, limits the owner permission override to
> regular files, and updates the nfsd_file_acquire_dir() kernel-doc.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/2] nfsd: return GDD4_UNAVAIL on permission denial in nfsd4_get_dir_delegation()
      commit: 853e0c9f6ea93381e7c3f3872a023c41a488fb3b
[2/2] nfsd: require NFSD_MAY_EXEC when acquiring directory delegations
      commit: 444caeef7b06fbde8de6e02b70a2080142a46fe6

--
Chuck Lever <cel@kernel.org>
