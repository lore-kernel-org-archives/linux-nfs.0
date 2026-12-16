Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459089;
	b=wZwSgZxL0XB+MBFm6uyrWCeLj6P/Mi+0YWobqxLDI+6KgGEY/PDsKoSMwpTa87xbbsMG
	 izBTTDR7g7XlBzxI4+6Xev4FxIRVe7eOlPzrWoLbRaEy4UF2lQKKXUwNx1xTnOWOkIPi6
	 jIwbAvcp5vggi9pm19xqCXbgr97UqiPAoNhUleu9Pa2b7z/T1xbppAmGuASf7d7xQwtDO
	 ESTZgesaz1DSar+g0bT0QCVdDRwm/HKdRQiLAR7JTZVStl0s+6Lkk1F8vIYfIyxNY606I
	 a0WPuDBQ3xHcLWWpvuNnIqVA8G9fc9keLXUxCfH7ZCGQMCNtB47PT80q4/TqQ3w3Cyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459089;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=4PYkLtKF320py2+XjntwlgzNrEcTfoRMYxsR6FGHAT8=;
	b=BPv/muGX0vEQjiwIZU6AtYPsi+vMkftakigg0X37WWJ0p9tnQJzLVqHwG8qfz1Zo+KQ8
	 7pr1LrsUsAaLkia3MoZr0dfWDyKZrzAADrcBcZseoGhm+AQMEtWPqDgj+EqVvQlW3eMBA
	 UZqRmtBSX+c1XgphcCUJPEgvt4f2n8BImREp8udJLtYsBdCBluLLiYy2W3HkFtcC/8kVi
	 xTRhxE4UnW7i3Io6DHnWiu+lKgKHAvmkpgDGWMAfkSD4FXCvCF9QyKnQVEk+Y8oBrtZF0
	 dphGBkdOB0FZYQyyr0SXdzcNjXDcS8tjYfzsgnk0NaAEilxb7JZqta7xXP6i1/xZ1sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ue2vNEgL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA2C606A326;
	Wed, 16 Dec 2026 22:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ue2vNEgL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CF641F00936;
	Wed, 16 Dec 2026 22:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797459089;
	bh=4PYkLtKF320py2+XjntwlgzNrEcTfoRMYxsR6FGHAT8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Ue2vNEgLIYI0q97CNMSBpBpcvdXulUWY39yNdXUAZVAjCMOw5qInV17qNpybI7XfI
	 xfjfWstu6hFViIW4MXSnpEUT6z/f7OqQIqe5MHVF08TDqCg1JuS5TreTWt1Sp8pU41
	 V+pdTzw3VwKuudzrPhoiGnfTWq86O2tAt3SBxYZqzboi+DY3PKWjnUXwAa5P2HgkW0
	 6PsCq4lHUHCYypzSqsBubUX/BPUQE7Xyk7wFgJsqCKyIG63pvYnflXWicN1bfLFpJg
	 XYvxHjqk0HJqEfcXOWAa7rI/vPXcgzO8kzBCXe0frfsXoM+FIktnL3DyRc9eZzkJqp
	 YfejJsUdTx3ZA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id C6F58F40066;
	Wed, 16 Dec 2026 17:11:27 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 16 Dec 2026 17:11:27 -0500
X-ME-Sender: <xms:jwwja4n9-NNKkv77YiFUTXltkOHbyyenxkAfxAMTl8T-U4_bvdjw8w>
    <xme:jwwjayrdp1gvbYDtN_t3dVseybK1qoV62MPJmyi7Pk_WjIG62vNX3h3s26ogXNTyR
    n_U6RuPI65qJN-yiaK_hlFkUkDeJMNYI1oUkSN7LLgWOkrWQml9HRLh>
X-ME-Proxy-Cause: dmFkZTF+ObbABCtsZPaeF/6QdMEtNCX/pSuFLZ3FfzO+kFB23rtcV5sk3lygNw1uMka8V4
    OKlP8/SRazw+8yDYpG1sDXo9l/I36k/5qKn8sZPt/RaDZ15+/FypQ+g/cSRfubIORyMTiM
    Yh8n+b3koHtEde2Ipm/3mw8O9lk5bAQCzfgx1IowhvO/TYJzEcQclA3XsITsr1/hkdqNOm
    JYruJFtgfciCE04j4L98/oM3ngZmgAoPEUv/FheRYFJyXOQOIs8nJ+HiNtPpo5ZRSmmgv4
    WtVnW0YMywOLZ0f7H0TM2hWgnt+OiqWHr7NS9rTLwz9uinPvI/HVFE0QjzYszjsSPrgJQo
    +7/3publFusihkbLG9GxMw3KnaDjYtd8ywvl4DP8WBSdB8Un5OoqLi890jIBySSll52q1x
    cUUy0ChzLceAn3toKVuCK1OBOGA7Mfx8CKwm5pTqDHIXjCEO9XTYwhTjjKK2XgvfqX5bQq
    NHLp+AgKSIaQkNyDHJ78wMdlJRi+xyuUiwlg9mlWIz9QRt/F4UhynNk72PjBw42Bvk+EXv
    i07pue21eht7jHt2C7rynX1rBdjPRhzgBfFBpf6SBFEXIbmX8CYncoiqdtUowMr9JTpmdC
    phUcd8lsBxEmgC+ZCQlonNRhjyi3U2HIXwKHKFvjEX0ipmqTxO/VtuaVhxCw
X-ME-Proxy: <xmx:jwwja5kWh_gcu8C1GZmcdomctp4baTmvmLNfxBbV0OWTNw3YTeVbcg>
    <xmx:jwwjaxb8qSo2TBmvLkyJ8ikGlXTs2rXymYDoYm97QIxodHxrHOEcOg>
    <xmx:jwwja0FSys4T5_NBcuLyK9WmBz2n7mEr81mn6_1tX7Fya98TwlG7xg>
    <xmx:jwwjawZtbDSS1sWNFcx4hr9edWf2vDVpK4zW4O2gvDN2bcpv8tOQLA>
    <xmx:jwwja4ynw82tPhdt-MZZjqGhyJm0jZz-VC4rEFlF5UN9DNJQAWHHDjH2>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 9A058780070; Wed, 16 Dec 2026 17:11:27 -0500 (EST)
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
X-ThreadId: AzU26koipe9F
Date: Wed, 16 Dec 2026 17:11:07 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Shuah Khan" <shuah@kernel.org>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <01d888bb-1263-4140-88e3-0679fe707424@slotpi15m67>
In-Reply-To: <20261216-delegts-wt-v1-1-8651807cda2b@kernel.org>
References: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
 <20261216-delegts-wt-v1-1-8651807cda2b@kernel.org>
Subject: Re: [PATCH 1/7] nfsd: don't wait for a frozen filesystem when unlocking it
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, Jeff Layton wrote:
> diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
> index 45c105a1fd2b..fd00f6bb3edc 100644
> --- a/fs/nfsd/nfs4state.c
> +++ b/fs/nfsd/nfs4state.c

> + * For open and lock stateids, freeze protection is taken under st_mutex.
> + * OPEN takes sb_writers under st_mutex to truncate, so taking them in
> + * the other order could deadlock against a pending freeze.
> + */

I don't see OPEN taking SB_FREEZE_WRITE here, because nfsd_setattr() skips
fh_want_write() when fh_dentry is already set. The file system might take
SB_FREEZE_FS, but freeze_super() drains SB_FREEZE_WRITE holders first, so
is there another path that needs this lock order?

Below items are reported by Sashiko and confirmed by other agents:


> +static int revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
> +			   struct nfs4_stid *stid, struct super_block *sb)
>  {
>  	struct nfs4_ol_stateid *stp;
>  	struct nfs4_delegation *dp;
> +	int ret = 0;
>
>  	switch (stid->sc_type) {
>  	case SC_TYPE_OPEN:
>  		stp = openlockstateid(stid);
>  		mutex_lock_nested(&stp->st_mutex, OPEN_STATEID_MUTEX);
> -		revoke_ol_stid(clp, stp);
> +		if (sb_start_write_trylock(sb)) {
> +			revoke_ol_stid(clp, stp);
> +			sb_end_write(sb);
> +		} else {
> +			ret = -EBUSY;
> +		}
>  		mutex_unlock(&stp->st_mutex);
>  		break;

Sashiko reports that a freeze starting after the up-front check can still
block the walkers under nfsd_mutex, either on an st_mutex held by a
truncating OPEN or in the walker's own nfs4_put_stid() when that put is the
last one after a racing CLOSE. If the lock order above isn't needed, maybe
each walker could take freeze protection before revoke_one_stid() and drop
it after nfs4_put_stid().


>  	case SC_TYPE_DELEG:
> +		if (!sb_start_write_trylock(sb))
> +			return -EBUSY;

Sashiko also reports that nfsd4_finalize_deleg_timestamps() does a second,
nested file_start_write_trylock(), which fails if a freeze becomes pending
after this one succeeds. FMODE_NOCMTIME is already clear by then, so the
timestamps are lost.


> diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
> index 5d17b335f2ed..b3401a54b67e 100644
> --- a/fs/nfsd/nfsctl.c
> +++ b/fs/nfsd/nfsctl.c

> +static bool nfsd_unlock_sb_frozen(struct super_block *sb)
> +{
> +	if (!sb_start_write_trylock(sb))
> +		return true;
> +	sb_end_write(sb);
> +	return false;
> +}

Sashiko reports that nfsd4_cancel_copy_by_sb() can still block in
kthread_stop() under nfsd_mutex, either when a freeze starts after this
check or when an async COPY reads from this file system and writes to a
different, frozen one. The cancel path could check both the source and
destination superblocks of each matching COPY, under nfsd_mutex, before
stopping the COPY.


-- 
Chuck Lever
