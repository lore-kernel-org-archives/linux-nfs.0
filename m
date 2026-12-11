Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024905;
	b=IgUvV7c13SO7uYVlFJHZyssV1l0iO3Ovsw/A+i350pvJPX3le3vS/tOAuvcfZUrs68iJ
	 MXnDzmzxG4MpIQKigHOphCLwEvvaQcTVhlSFEphP3oaFh7kzfQdJnIrn/v8skA1/Nwvem
	 lY87Akx8mdBEN1Lql6y8krQpBrrWypJxxLxWNIcK8NqRGB9iPrqpUeUvtyi3B4h8TGAu7
	 eWzJAMvJaAgAQ/RM7FFJDQ/tj4VVo2QAYHkqbe9P+dQ7exVVWYmoE7/kbUkUn9cR0f/Fk
	 LD0VnflLvGJxexP6JGpwM99rHVacyV3IEXn4TP3POeddU5e5LaooLXE0+t0OoT3Qpkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024905;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Debian-User;
	bh=6ld5nCnb/hAY7Awvt/EVIcrqe7UYixiWkUslqxqadLM=;
	b=uMWLdyZSUA+p69uwfMhPiJw1+srx7R98CQ2l/2DJhAguyRD2+L+/FSTEKr1GsLet/rOR
	 xHsqsJtO2M9pd2ZQ0AV7oP7sTW/BM7wPFbJISqxhQ4tewIlAVorm8PtnOC+p4j2gp4qwN
	 BHWRJpfun1D1lADSOrSJtccMkKBaEzeJsophQIalBttNqueC2ryPo7iVWMRnTHvv8PCxF
	 Y4wLztdZmPDyQ6gq4Mm1/PG8jLvsXGLsl4hY1l0m1imz01xdjVCJTzuVpPXTzOt2vw9Y6
	 3Ytm2xbUADZmJipU+gHXVD7fmDac8sdbE3Mn20hi4BvhAJcp9kURD7NEmddO8rpRa5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Ke2awcgx;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F180606A32E
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 21:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F180606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Ke2awcgx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=6ld5nCnb/hAY7Awvt/EVIcrqe7UYixiWkUslqxqadLM=; b=Ke2awcgxhVnb+cnnFf9VL1RwIM
	3MVwRzs00w6NKLuoRwAIQvwh7lEMtiMjS9LVGJlyeHGVN5dNvBoyycd9THz4Mz2kvg6Zfpd8m9Mee
	DsmIhyB9bh7blrA0P+Ab6n109VAw0Mx1uZf7JHmESWWRueP0FNDJSUV5uPG4fJ10cYzDRgqhFQxtb
	EvR11/HWDHK1wQ4AWRnuTCXZ+M/O6pQzkJhNkpJbpb03XLCG0xBl7eyhDCNrqXD34C4BtSouxs2qD
	88FRm4Qf9cRR/tfTCXKryjDslGWV9dNzlxWu+9BQVatcWD8GwgNSXZ6n6KN7sxwZINISA13oVTGcM
	ooZV1/5w==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <carnil@debian.org>)
	id 1xc8GW-001cK5-0d;
	Fri, 11 Dec 2026 21:34:56 +0000
Received: by eldamar.lan (Postfix, from userid 1000)
	id 84400DC0428; Fri, 11 Dec 2026 22:34:55 +0100 (CET)
Date: Fri, 11 Dec 2026 22:34:55 +0100
From: Salvatore Bonaccorso <carnil@debian.org>
To: Benjamin Coddington <ben.coddington@hammerspace.com>, steved@redhat.com
Cc: linux-nfs@vger.kernel.org
Subject: Re: [PATCH] nfsdcld: stop polling a dead cld pipe after nfsd shuts
 down
Message-ID: <axxsf0MVtSazWgI4@eldamar.lan>
References: <18b45da6abb51186d62cc0f8fb559fe8fa2bd0d2.1795106790.git.bcodding@hammerspace.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <18b45da6abb51186d62cc0f8fb559fe8fa2bd0d2.1795106790.git.bcodding@hammerspace.com>
X-Debian-User: carnil

Hi Benjamin, Steve,

On Thu, Nov 19, 2026 at 11:48:22AM -0500, Benjamin Coddington wrote:
> When nfsd shuts down, the kernel removes rpc_pipefs/nfsd/cld. The next
> read on the open pipe fails, and cld_pipe_read_msg() tries to reopen it.
> That open fails with ENOENT, cld_pipe_open() leaves the old fd and event
> in place, and cldcb() re-adds the event on the dead fd. The fd always
> reports HUP, so nfsdcld spins at full CPU and floods syslog with "pipe
> read failed: Broken pipe" until nfsd comes back.
> 
> If the reopen fails, close the dead pipe and drop its event. The
> inotify watch on the pipefs directory reopens the pipe when nfsd
> recreates it.
> 
> Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
> ---
>  utils/nfsdcld/nfsdcld.c | 26 ++++++++++++++++++++++++--
>  1 file changed, 24 insertions(+), 2 deletions(-)
> 
> diff --git a/utils/nfsdcld/nfsdcld.c b/utils/nfsdcld/nfsdcld.c
> index 772cf3147e88..3ffecb5a28f7 100644
> --- a/utils/nfsdcld/nfsdcld.c
> +++ b/utils/nfsdcld/nfsdcld.c
> @@ -186,6 +186,19 @@ cld_pipe_open(struct cld_client *clnt)
>  	return 0;
>  }
>  
> +static void
> +cld_pipe_close(struct cld_client *clnt)
> +{
> +	if (clnt->cl_event) {
> +		event_free(clnt->cl_event);
> +		clnt->cl_event = NULL;
> +	}
> +	if (clnt->cl_fd >= 0) {
> +		close(clnt->cl_fd);
> +		clnt->cl_fd = -1;
> +	}
> +}
> +
>  static void
>  cld_inotify_cb(int UNUSED(fd), short which, void *data)
>  {
> @@ -753,7 +766,15 @@ cld_pipe_read_msg(struct cld_client *clnt)
>  	return 0;
>  
>  fail_read:
> -	cld_pipe_open(clnt);
> +	/*
> +	 * If the pipe is gone, re-arming the dead fd would spin on HUP.
> +	 * Drop it and let cld_inotify_cb reopen the pipe when it returns.
> +	 */
> +	if (cld_pipe_open(clnt) < 0) {
> +		xlog(D_GENERAL, "%s: waiting for %s to reappear",
> +			__func__, pipepath);
> +		cld_pipe_close(clnt);
> +	}
>  	return -1;
>  }
>  
> @@ -794,7 +815,8 @@ cldcb(int UNUSED(fd), short which, void *data)
>  		cld_not_implemented(clnt);
>  	}
>  out:
> -	event_add(clnt->cl_event, NULL);
> +	if (clnt->cl_event)
> +		event_add(clnt->cl_event, NULL);
>  }
>  
>  int
> 
> base-commit: 79770ef91411cc2d3f97eb5efdd43a7d39b0070e
> -- 
> 2.53.0

Your changes on top of nfs-utils-3-2-1 fix the issue for me as well.

Tested-by: Salvatore Bonaccorso <carnil@debian.org>

Regards,
Salvatore
