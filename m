Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542207;
	b=pbkJCiHQDw6DDKAc4SRIlqCTb/l4yX3r/oX1+j64CUuuXVYj8hm6M0LrRz3XVu+sZNH1
	 3keYP4Co0fyzICKpZ8Nlve3JUG3Rp+N6HTtgVVHVk/A9rMK+uTjx65XBYPE4VcyaNRj9h
	 ORvjQT+aRligVXE7dZaXjQpmp9pyLYhSGOqMgTsHcqPHcL834KAwINzjzZ48rSlKZW89l
	 dYEPL4KCLJXOPR/pOKQUTVn4sWxekTij6QIctmvQ6o7TGStxvdGSFbAVXEVsAXVYeh1MC
	 qPEBBYVj+Fe3iUbwEMPMsr4QlBgViOS5Qnn3aNo6UB+bIxolniba8TFeWlFj7W3VzKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542207;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=YyK2PMo21ld1L74dHzOolCzUDHjsfM2AGImw89lt+Mo=;
	b=DPH5RZaiRecZr8Q3jtJvWBchDpBUp5qMA+JEr+zbLevCUqVYnBD+HNqvO6mipEtRmEsr
	 shqs5Xk7FX5VvnoMPyM2+w1dRZYdsOKHje/RxuSwpccn89na3uYvfybF45wC565ZXPuRv
	 BAHSkVMK/n7qwmb19KeIgEHsz3jYkJqikVerYxHuJCbx8bTRXIeWtpySgtoDBcgwqLLsj
	 Se4OL0Yd01rR2ZFq5/3wZLFmA7O3KXnQ43ANhCK1VMWV34vdbxMFPesEX5czwIAA4TCpI
	 5lv4w4/MPa/BCio63CcKAr+G2vrlOkgdkcM4UJm3tp2mGmBT7TiqFNTC4zMN0cpmavw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LSI/cZlr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314CC606A68C;
	Thu, 17 Dec 2026 21:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSI/cZlr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7FB1F000E7;
	Thu, 17 Dec 2026 21:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542206;
	bh=YyK2PMo21ld1L74dHzOolCzUDHjsfM2AGImw89lt+Mo=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=LSI/cZlr3+osyWLIa7HIO7On8ZG97jLmmRaDHgvD7FOfshEKzIaNT8T166Fd2HQgb
	 NvVjt1sAsZ2NqH9tNTuNDVUbq/ObfsWKkSbSGNUvp5NyqbzkEs8az6/u2BP7KA+Gbw
	 wglBdHFWap3DE8qSn1m/WST+rIm1kyndF5w8BK41KnhxcHKtQly1SpwFYCHuUUysJ1
	 a47JMOSTA9/Qza4u902lIgKiFUthxJPpkm42lPEy5NtX1PC6gS/Js6RsIzZy6tVvtm
	 q4JlTXwjFp2ioPIKxagb1FdKUps+5CG6Iorn6Vq+ihi3LO9sxjjkrp+wrkLILhi18A
	 Zxb+8V3JXakrg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 9A1ADF40069;
	Thu, 17 Dec 2026 16:16:45 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Thu, 17 Dec 2026 16:16:45 -0500
X-ME-Sender: <xms:PVEka-IxD3-JGwh2o6KYG8N4APB_wtkfwhNbRuBHeEBUFNSgWgeCgg>
    <xme:PVEkaw8dMJQR679jhw1K-ZjrudjNLMtNgI1vZGwqJqCW6RWJdxu3EtnE8zt_CVnEI
    -4NZ38dlvfhC7Z-JSx4w35SmVvb9Iu-Yw29vAoPBHOxGw4YQfBFAA1q>
X-ME-Proxy-Cause: dmFkZTF+nVnyUooPHUlr3UcTOQjtIoN6MtE0rNnicffVz8dmVYN1JeBRY0z8MUvf5ZHLzB
    v95i5z1kWi2LduEgnNfRs6MMzBO1D7t5aeqOrWdxNrpjedX3B/zW0xqWB9itJe8bSyx6zF
    FyeFH5m/WJHsywr319O9zeXUnVTOJI+8cvJ4aHIW9GzhsnBlzGv5QeoNV6k8x4dsbKP1fR
    lhEcCNJP5A506fkgTTOdPQs5XIDnAmscmYUkHI2f5m0Lr+MzfTQHj+5PuD4ly00PAO964T
    /HyOOThmmaCdNZZ6XoXfbrqrZxP0bOp8DQcwblysJ+KVnAmqChwFRYNAdzSvIsG4o01FEJ
    kf4GU8yP3xmOpcZqJl/ByTjT00+3H6Q+Bn7ANIMQ5KIj/hrZ+Xkpd5z7XIwsSwZyaYiLjR
    NnSCeChdS8jEcaA9x1oiTSLeJP5Ko+gVkxKvHW2NzLMDss4ENzPG/NqesPLN4d3l6ISse1
    IC+s6YQw9FTW6ISC2+OwSDz5BkJww8aKOZ7Tr4QWPMtHi1UrBLOFiU3ujHfSz7L+g+tSoG
    JZedhoqnaenfXcVrot/+4+QXCcgWoekDv6XXvpRY30QXdvszHllzqpKJxfpwKoI69hcoLb
    m94n9eRluh++hhzYB/7RwjVBG2KKwUe32//K3Q7FWlz20g2+vCt+RH8s2mjQ
X-ME-Proxy: <xmx:PVEkawqsCHTfPYIb9evMPNXipuXtpgBOJt_kjRB6uFCJX5JEDh9LnA>
    <xmx:PVEkazMjRu_e5qEOgBYcN-YDR6KG7uipbfJ0pkeJPBK6gMxNTYhJcg>
    <xmx:PVEka5oHJwXlTjUUS95I5UXhPamsDTwyqp1Gr1jnSppdvsy4AGR3Eg>
    <xmx:PVEka-uZ3wCzoQd6gddzi-KUsz0MITPgoMfn_MSl5Y5dAWu18s7oFA>
    <xmx:PVEkaw2DP04mkelRPa7UslXnC11ah6yVLvaBPzbC9n1s7cIcVJWcsVK5>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 75387780070; Thu, 17 Dec 2026 16:16:45 -0500 (EST)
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
X-ThreadId: A7qP0WizZUco
Date: Thu, 17 Dec 2026 16:16:25 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>, "Shuah Khan" <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Message-Id: <06b9edae-f89c-48e1-9602-66963463813e@app.fastmail.com>
In-Reply-To: <20261217-delegts-wt-v3-1-8381903a3380@kernel.org>
References: <20261217-delegts-wt-v3-0-8381903a3380@kernel.org>
 <20261217-delegts-wt-v3-1-8381903a3380@kernel.org>
Subject: Re: [PATCH v3 1/8] nfsd: don't wait for a frozen filesystem when unlocking it
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Thu, Dec 17, 2026, at 1:48 PM, Jeff Layton wrote:
> Revoking an open stateid can drop nfsd's last reference to an unlinked
> file. nfsd closes files with __fput_sync(), so the final iput runs in
> the revoking task, and ext4_evict_inode() waits in sb_start_intwrite()
> for the filesystem to thaw. Writing a path to
> /proc/fs/nfsd/unlock_filesystem while that path's filesystem is frozen
> then blocks until it thaws, holding nfsd_mutex and the stateid's
> st_mutex:
>
>   ext4_evict_inode
>   evict
>   __fput
>   nfsd_file_free
>   release_all_access
>   revoke_ol_stid
>   revoke_one_stid
>   nfsd4_revoke_states
>   write_unlock_fs
>
> NFSD_CMD_UNLOCK_FILESYSTEM blocks the same way. NFSD_CMD_UNLOCK_EXPORT
> also closes cached files directly, in nfsd_file_close_export(). Before
> revoking anything, unlock_filesystem cancels async COPYs on the
> filesystem and waits for their threads, which may themselves be waiting
> in sb_start_write() for the thaw.
>
> Return -EBUSY instead when the filesystem is frozen:
>
> - unlock_filesystem refuses up front if it can't get freeze
>   protection, before touching locks, COPYs or state.
> - nfsd4_revoke_states() and nfsd4_revoke_export_states() get freeze
>   protection before they look up each stateid, and hold it until they
>   have revoked it and put their reference, either of which can drop the
>   last reference to an unlinked file. That covers a freeze that starts
>   after the up-front check. If they can't get it, they stop and return
>   -EBUSY without a reference to put; stateids already revoked stay
>   revoked. While SB_FREEZE_WRITE is held, a freeze can't go on to
>   SB_FREEZE_FS, so neither the final iput nor a task holding st_mutex,
>   which takes at most SB_FREEZE_FS under it (an OPEN's truncate, the
>   final fput of a CLOSE), can wait for the thaw.
> - nfsd_file_close_export() holds freeze protection while it closes the
>   export's cached files, and returns -EBUSY if it can't get it.
> - nfsd4_cancel_copy_by_sb() cancels nothing, and returns -EBUSY, if an
>   async COPY on the filesystem has its other file on a frozen one: a
>   COPY between two filesystems can be waiting for the other's thaw.

If a freeze starts before kthread_stop() returns, the copy thread can
still block in file_start_write().

Also, nlm_fclose() defers the final fput() to syscall exit, so a freeze
starting after the check can stall the caller. nfsd_mutex isn't held by
then... Is there a plan for dealing with lockd?

It might be easier if you split this patch into smaller pieces.


-- 
Chuck Lever
