Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223417;
	b=AN/OYGVTUq96wLgQ36EQpPsPyTLUmKmooWfhOLdW2PdY7m/lBSKQUkISawSmRCGRJRy9
	 nLbtNnC6WqZ+LvTekvDYn3EwsKvFzmWU3iMHI0zYdPYMUiselCeOE9Cr/y5pVcvcWM+Rn
	 puLyvWfwezCXrMHhYdpCV7roWVWVFPhbsF9kv5BQMWkYNnqDQU+R6tPz1a2QILRNAk1WO
	 HU7NSlug4Aphmfa629axSTJ4ByF4BNO2/NZ/UT98TezfYt26VEzMTCLcybXduG6iiwbR5
	 bk032d+lXenZD8JDo9Ofwi0L4Pf1nZdqM6TNd1UX1ydzQKue+1H/i2CWakBojO8Fj/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223417;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S8pPxVNnL09IS/CJuAfiQjnJvS9RQ3yZ559mQumkyW4=;
	b=5hZIqsMStTnxU2JGzn/aZypByozxE+m1tBBCiHRetyC3eYxR1Fe5mCfVTw683hnZgP8J
	 EfTXrNDZWp68vTkBC4PyA/g7GCvS3aC74p+RdpBCwz/VM5/KcHvAOYqlg/LFaxzytwVds
	 KoPO6OhdkgjhlvKchGl7SCasDWrlC4b0hgn1HDk0pJHuUU8YzhQof/2Guvi7v6KTeZ+po
	 9KAPbOM/OvPepTqBmodsNrIfq3cYZ6N3OVWM3jHWEzkm4EoCBPFqoUExZ9XfCXnmz2QJ5
	 0XNh8DGB0cwg3u+8YP27O5xkYAgQ5cv7jaEAIgy+QIGhk0ZrpAd0hZWk/ezaHuI7E8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JrAPGi83;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JyQDwI58;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB019606A31A
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 14:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB019606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JrAPGi83;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JyQDwI58
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796223415;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S8pPxVNnL09IS/CJuAfiQjnJvS9RQ3yZ559mQumkyW4=;
	b=JrAPGi83kT0v+fSuIh8kg+jszmPlzPF7FlVWNUBgRYb7sQ/EQ0PqrryCIFNUNeaSvvGKdK
	fqZ10DuJiwX+SppiGk841SrZx8zsmatvtRO8fO1tSPWghXOZxyF3oAhxIoIOgUvCVSOQF7
	Tx2AtuUynsv71U+D09Hbwp4Zegut1DE=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-379-MY45x4pAPyiTlAYN9Grsqg-1; Wed, 2 Dec 2026 14:56:53 +0000
X-MC-Unique: MY45x4pAPyiTlAYN9Grsqg-1
X-Mimecast-MFC-AGG-ID: MY45x4pAPyiTlAYN9Grsqg_1796223413
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b502255651so203439497b3.1
        for <linux-nfs@vger.kernel.org>; Wed, 02 Dec 2026 06:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796223413; x=1796828213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8pPxVNnL09IS/CJuAfiQjnJvS9RQ3yZ559mQumkyW4=;
        b=JyQDwI588rRQeJgqJ8lR3DSUA6HFfCAbeTuwXEO4eBH/RlXJ7QRvLuM+Skf/92p/4h
         FkDUcWqiAISf9eZ73vVVMFHuxqhZNDOmnddUxiPuYGXpbBzO4fMXUR/gT1UVPj46JzG4
         bb8CdP3U0ccPvqtZz9V3Fkub1QOpbCsvyck1Rr/j57b7erkM5oSE1k8fmmZNb2XfNlrz
         z2ZyFVBPSxnW0CUnZtlstYf+kFa1hJTmAzbucMuawjbPG+Li1i2UYXi12X/QBl+bTFDl
         SKPGrMrQaap0uvYPGrDQsgjXpfecm1LNaQGvCEXzoA5ZC6lQGkGMZvaZr03OQfnJC15O
         iqyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223413; x=1796828213;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8pPxVNnL09IS/CJuAfiQjnJvS9RQ3yZ559mQumkyW4=;
        b=hqoze24Za0KG4HbuPPLHOMULGiAVaToRtqVqx/PRMZX+c+xkwosOnhhZ2t4kOgaL4J
         912eWAmi+x+ynD73nDqCHzjksNMMsRKNSF10y7hpaJ3NZ/bkYEjCAogD9qZ097LHbgp0
         IBZdoVrht/om7A8i3u9zZo41WMjdqbSlAm8R/eLvfvvwXGBB00iMSaZY3RYf/oTzkrbT
         ifT9QpZrGV5Nq+H55UXf2O/1pkw2Uw6QyN4pS2UQ5vcGrQRQlYv3NNCHzFSYiw31YHd4
         G4jsQA4hGxmKqJ+t9KdYV8jF41kL7Se5ny8rxsObMxZ2OgPnva55608ezGIyLCADQqOD
         EyCw==
X-Forwarded-Encrypted: i=1; AL+hErHRnDpFgJ5kX3fFwhjRo6iacnpA2b099hnRwO00SQxln8f0FCjV+xnppAQsUGh9ejxnHHa0glidy9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ntCPd5rVqb6ndG6j0lc1lBPyzOKwktb1wJSV/gIF8QJhQ8qaS
	5TYtek5xmr6R++TMMbY0/KsfMZlbkvaVUwP+CGABFXfXYeA4Dq8U+xL86cDGF8M3MgzcoonfPP/
	bt1/x5VvAVX6S9u+je9l6AMv+aGE5xTWTj0XFjeHk2UliJMM+IvRSI2cBlvSFEA==
X-Gm-Gg: AZFdTZevxl0ki6Lz1DZne2JogKx/Le+yBjZVcVgG12i2nYkL5HqCPMwNKbTEwNDcWxU
	0hL9phkB2MAIm+dXYz+BQzI1KsSEbYfuJZUGwh0VMGE2Jdmd1jqVZVC3eq32CJIRB+2NDC36EUi
	IQW3lOSrpz6MSyCGO5v8FBTKH7eprjfVsvOvuhipjUhtYrCUJAnrjO4xZ6OcN7sjTQ63fpu3NOg
	TsF3KsEjepaX5HXTMLB97Oh+BAViX40+/EqS/9c00hAQB72dBnqunmPE3eZIzeHN1c5OU7Y4XT4
	jcQSMLzDFHiDEJ8UEBH8DuJN3bn5D4KOLt+4KRb+Y6HnBJdG1qDezq+jBVAyp1z6Vor0vRDpv5E
	Lg34TnoonpClz5N6486NM5DYN82NxK2xEwNAS507f+XSiSG4=
X-Received: by 2002:a05:690c:b03:b0:8b3:90db:a822 with SMTP id 00721157ae682-8b5204d79d2mr162231517b3.50.1796223412906;
        Wed, 02 Dec 2026 06:56:52 -0800 (PST)
X-Received: by 2002:a05:690c:b03:b0:8b3:90db:a822 with SMTP id 00721157ae682-8b5204d79d2mr162231437b3.50.1796223412402;
        Wed, 02 Dec 2026 06:56:52 -0800 (PST)
Received: from [172.31.1.12] ([70.105.240.105])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52035bd70sm161154207b3.44.2026.12.02.06.56.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:56:51 -0800 (PST)
Message-ID: <21709f6d-cf0e-4df2-924b-362141aab7ad@redhat.com>
Date: Wed, 2 Dec 2026 09:56:50 -0500
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH nfs-utils v2] mountd: fetch root filehandles over netlink
To: Jeff Layton <jlayton@kernel.org>
Cc: Ben Coddington <bcodding@hammerspace.com>, linux-nfs@vger.kernel.org
References: <20261021-nfsd-filehandle-get-v2-1-a317c596c9e6@kernel.org>
Content-Language: en-US
From: Steve Dickson <steved@redhat.com>
In-Reply-To: <20261021-nfsd-filehandle-get-v2-1-a317c596c9e6@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10/21/26 7:44 AM, Jeff Layton wrote:
> Try NFSD_CMD_FILEHANDLE_GET first in cache_get_filehandle(), falling
> back to /proc/fs/nfsd/filehandle when netlink is unavailable or the
> kernel predates the new command. Remember an -EOPNOTSUPP so older
> kernels don't pay a failed netlink round trip on every MNT. Sync the
> bundled nfsd_netlink.h with the new command and attributes, and
> require them in the configure probe.
> 
> Signed-off-by: Jeff Layton <jlayton@kernel.org>
> ---
> This version just adds a minor optimization when netlink isn't
> available. This is the userland piece of the kernel patchset here:
> https://lore.kernel.org/linux-nfs/20261020-nfsd-filehandle-get-v1-1-8c54f625800b@kernel.org/
> ---
> Changes in v2:
> - Stop trying FILEHANDLE_GET after the first -EOPNOTSUPP
> - Link to v1: https://patch.msgid.link/20261020-nfsd-filehandle-get-v1-1-9161873b43b6@kernel.org
> ---
>   configure.ac                    |   2 +-
>   support/export/cache.c          | 171 ++++++++++++++++++++++++++++++++++++----
>   support/include/lockd_netlink.h |   1 +
>   support/include/nfsd_netlink.h  |  15 +++-
>   4 files changed, 171 insertions(+), 18 deletions(-)
> 
> diff --git a/configure.ac b/configure.ac
> index 76d7b72fa9d4..2c13292961bf 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -283,7 +283,7 @@ AC_CHECK_HEADERS(linux/nfsd_netlink.h)
>   
>   # ensure the system netlink headers have the latest features
>   AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[#include <linux/nfsd_netlink.h>]],
> -			                   [[int foo = NFSD_A_SERVER_SOCK_USERSPACE_RPCBIND;]])],
> +			                   [[int foo = NFSD_CMD_FILEHANDLE_GET;]])],
>   			   [AC_DEFINE([USE_SYSTEM_NFSD_NETLINK_H], 1,
>   				      ["Use system's linux/nfsd_netlink.h"])])
>   AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[#include <linux/lockd_netlink.h>]],
> diff --git a/support/export/cache.c b/support/export/cache.c
> index 2724dd3befbb..3c7ee9f90ac1 100644
> --- a/support/export/cache.c
> +++ b/support/export/cache.c
> @@ -4128,30 +4128,135 @@ int cache_export(nfs_export *exp, char *path)
>   	return cache_export_ent(buf, sizeof(buf), domain, &exp->m_export, path);
>   }
>   
> -/**
> - * cache_get_filehandle - given an nfs_export, get its root filehandle
> - * @exp: target nfs_export
> - * @len: length of requested file handle
> - * @p: NUL-terminated C string containing export path
> +struct filehandle_get_data {
> +	struct nfs_fh_len	*fh;
> +	int			got_reply;
> +	int			kern_err;
> +	int			done;
> +};
> +
> +static int filehandle_get_valid_cb(struct nl_msg *msg, void *arg)
> +{
> +	struct filehandle_get_data *data = arg;
> +	struct genlmsghdr *gnlh = nlmsg_data(nlmsg_hdr(msg));
> +	struct nlattr *tb[NFSD_A_FILEHANDLE_MAX + 1];
> +	int len;
> +
> +	if (nla_parse(tb, NFSD_A_FILEHANDLE_MAX,
> +		      genlmsg_attrdata(gnlh, 0),
> +		      genlmsg_attrlen(gnlh, 0), NULL) < 0 ||
> +	    !tb[NFSD_A_FILEHANDLE_HANDLE]) {
> +		data->kern_err = -EBADMSG;
> +		return NL_SKIP;
> +	}
> +
> +	len = nla_len(tb[NFSD_A_FILEHANDLE_HANDLE]);
> +	if (len <= 0 || len > NFS3_FHSIZE) {
> +		data->kern_err = -EBADMSG;
> +		return NL_SKIP;
> +	}
> +
> +	memset(data->fh->fh_handle, 0, sizeof(data->fh->fh_handle));
> +	memcpy(data->fh->fh_handle,
> +	       nla_data(tb[NFSD_A_FILEHANDLE_HANDLE]), len);
> +	data->fh->fh_size = len;
> +	data->got_reply = 1;
> +	return NL_SKIP;
> +}
> +
> +static int filehandle_get_ack_cb(struct nl_msg *UNUSED(msg), void *arg)
> +{
> +	struct filehandle_get_data *data = arg;
> +
> +	data->done = 1;
> +	return NL_STOP;
> +}
> +
> +static int filehandle_get_error_cb(struct sockaddr_nl *UNUSED(nla),
> +				   struct nlmsgerr *nlerr, void *arg)
> +{
> +	struct filehandle_get_data *data = arg;
> +
> +	data->kern_err = nlerr->error;
> +	data->done = 1;
> +	return NL_STOP;
> +}
> +
> +/*
> + * Fetch an export's root filehandle over netlink.
>    *
> - * Returns pointer to NFS file handle of root directory of export
> + * Returns 0 with @fh filled in, -EOPNOTSUPP when the running kernel
> + * does not implement FILEHANDLE_GET, or another negative errno.
> + */
> +static int nl_cache_filehandle(char *domain, char *path, int len,
> +			       struct nfs_fh_len *fh)
> +{
> +	struct filehandle_get_data data = { .fh = fh };
> +	struct nl_msg *msg;
> +	struct nl_cb *cb;
> +	int ret;
> +
> +	msg = cache_nl_new_msg(nfsd_nl_family, NFSD_CMD_FILEHANDLE_GET, 0);
> +	if (!msg)
> +		return -ENOMEM;
> +
> +	if (nla_put_string(msg, NFSD_A_FILEHANDLE_DOMAIN, domain) < 0 ||
> +	    nla_put_string(msg, NFSD_A_FILEHANDLE_PATH, path) < 0 ||
> +	    nla_put_u32(msg, NFSD_A_FILEHANDLE_MAXSIZE, len) < 0) {
> +		nlmsg_free(msg);
> +		return -ENOMEM;
> +	}
> +
> +	cb = nl_cb_alloc(NL_CB_DEFAULT);
> +	if (!cb) {
> +		nlmsg_free(msg);
> +		return -ENOMEM;
> +	}
> +
> +	nl_cb_set(cb, NL_CB_VALID, NL_CB_CUSTOM, filehandle_get_valid_cb, &data);
> +	nl_cb_set(cb, NL_CB_ACK, NL_CB_CUSTOM, filehandle_get_ack_cb, &data);
> +	nl_cb_err(cb, NL_CB_CUSTOM, filehandle_get_error_cb, &data);
> +
> +	ret = nl_send_auto(nfsd_nl_cmd_sock, msg);
> +	nlmsg_free(msg);
> +	if (ret < 0) {
> +		nl_cb_put(cb);
> +		return ret;
> +	}
> +
> +	while (!data.done) {
> +		ret = nl_recvmsgs(nfsd_nl_cmd_sock, cb);
> +		if (ret < 0)
> +			break;
> +	}
> +	nl_cb_put(cb);
> +
> +	if (data.kern_err)
> +		return data.kern_err;
> +	if (!data.got_reply)
> +		return ret < 0 ? ret : -EIO;
> +	return 0;
> +}
> +
> +/*
> + * Fetch an export's root filehandle via /proc, for kernels that predate
> + * FILEHANDLE_GET.
>    *
> - * {
> - *   echo $domain $path $length
> + * {
> + *   echo $domain $path $length
>    *   read filehandle <&0
>    * } <> /proc/fs/nfsd/filehandle
>    */
> -struct nfs_fh_len *
> -cache_get_filehandle(nfs_export *exp, int len, char *p)
> +static int proc_cache_filehandle(nfs_export *exp, int len, char *p,
> +				 struct nfs_fh_len *fh)
>   {
> -	static struct nfs_fh_len fh;
>   	char buf[RPC_CHAN_BUF_SIZE], *bp;
>   	int blen, f;
>   
>   	f = open("/proc/fs/nfsd/filehandle", O_RDWR);
>   	if (f < 0) {
>   		f = open("/proc/fs/nfs/filehandle", O_RDWR);
> -		if (f < 0) return NULL;
> +		if (f < 0) return -1;
>   	}
>   
>   	bp = buf, blen = sizeof(buf);
> @@ -4161,18 +4266,52 @@ cache_get_filehandle(nfs_export *exp, int len, char *p)
>   	qword_addeol(&bp, &blen);
>   	if (blen <= 0 || cache_write(f, buf, bp - buf) != bp - buf) {
>   		close(f);
> -		return NULL;
> +		return -1;
>   	}
>   	bp = buf;
>   	blen = cache_read(f, buf, sizeof(buf));
>   	close(f);
>   
>   	if (blen <= 0 || buf[blen-1] != '\n')
> -		return NULL;
> +		return -1;
>   	buf[blen-1] = 0;
>   
> -	memset(fh.fh_handle, 0, sizeof(fh.fh_handle));
> -	fh.fh_size = qword_get(&bp, (char *)fh.fh_handle, NFS3_FHSIZE);
> +	memset(fh->fh_handle, 0, sizeof(fh->fh_handle));
> +	fh->fh_size = qword_get(&bp, (char *)fh->fh_handle, NFS3_FHSIZE);
> +	return 0;
> +}
> +
> +/**
> + * cache_get_filehandle - given an nfs_export, get its root filehandle
> + * @exp: target nfs_export
> + * @len: length of requested file handle
> + * @p: NUL-terminated C string containing export path
> + *
> + * Returns pointer to NFS file handle of root directory of export
> + *
> + * The handle is fetched over netlink whenever the command socket is up
> + * and the kernel implements FILEHANDLE_GET, and via /proc otherwise.
> + */
> +struct nfs_fh_len *
> +cache_get_filehandle(nfs_export *exp, int len, char *p)
> +{
> +	static struct nfs_fh_len fh;
> +	/* Remembered so older kernels don't pay a netlink round trip per MNT */
> +	static bool nl_unsupported;
> +	int err;
> +
> +	if (nfsd_nl_cmd_sock && !nl_unsupported) {
> +		err = nl_cache_filehandle(exp->m_client->m_hostname, p,
> +					  len, &fh);
> +		if (!err)
> +			return &fh;
> +		if (err != -EOPNOTSUPP)
> +			return NULL;
> +		nl_unsupported = true;
> +	}
> +
> +	if (proc_cache_filehandle(exp, len, p, &fh) < 0)
> +		return NULL;
>   	return &fh;
>   }
>   
> diff --git a/support/include/lockd_netlink.h b/support/include/lockd_netlink.h
> index 21c65aec3bc6..2d766a0fa6ea 100644
> --- a/support/include/lockd_netlink.h
> +++ b/support/include/lockd_netlink.h
> @@ -2,6 +2,7 @@
>   /* Do not edit directly, auto-generated from: */
>   /*	Documentation/netlink/specs/lockd.yaml */
>   /* YNL-GEN uapi header */
> +/* To regenerate run: tools/net/ynl/ynl-regen.sh */
>   
>   #ifndef _UAPI_LINUX_LOCKD_NETLINK_H
>   #define _UAPI_LINUX_LOCKD_NETLINK_H
> diff --git a/support/include/nfsd_netlink.h b/support/include/nfsd_netlink.h
> index 400322857d16..dcd2126d848b 100644
> --- a/support/include/nfsd_netlink.h
> +++ b/support/include/nfsd_netlink.h
> @@ -51,7 +51,9 @@ enum nfsd_xprtsec_mode {
>   };
>   
>   /*
> - * Constraints that apply to an rpcbind registration.
> + * Constraints that apply to an rpcbind registration. no-udp means the kernel
> + * would not have registered this program and version over UDP, so the caller
> + * must skip the udp and udp6 netids for it.
>    */
>   enum nfsd_rpcbind_flags {
>   	NFSD_RPCBIND_FLAGS_NO_UDP = 1,
> @@ -278,6 +280,16 @@ enum {
>   	NFSD_A_SERVER_STATS_MAX = (__NFSD_A_SERVER_STATS_MAX - 1)
>   };
>   
> +enum {
> +	NFSD_A_FILEHANDLE_DOMAIN = 1,
> +	NFSD_A_FILEHANDLE_PATH,
> +	NFSD_A_FILEHANDLE_MAXSIZE,
> +	NFSD_A_FILEHANDLE_HANDLE,
> +
> +	__NFSD_A_FILEHANDLE_MAX,
> +	NFSD_A_FILEHANDLE_MAX = (__NFSD_A_FILEHANDLE_MAX - 1)
> +};
> +
>   enum {
>   	NFSD_CMD_RPC_STATUS_GET = 1,
>   	NFSD_CMD_THREADS_SET,
> @@ -298,6 +310,7 @@ enum {
>   	NFSD_CMD_UNLOCK_FILESYSTEM,
>   	NFSD_CMD_UNLOCK_EXPORT,
>   	NFSD_CMD_SERVER_STATS_GET,
> +	NFSD_CMD_FILEHANDLE_GET,
>   
>   	__NFSD_CMD_MAX,
>   	NFSD_CMD_MAX = (__NFSD_CMD_MAX - 1)
> 
> ---
> base-commit: 9b32b60f7b7b9e79df9e3650ec1b90df354fe61a
> change-id: 20261020-nfsd-filehandle-get-10e251a13cef
> 
> Best regards,
This commit no longer applies due to:

commit a431a45bc3b17da50f8854f85729444840631dbc
Author: Jeff Layton <jlayton@kernel.org>
Date:   Fri Nov 13 10:35:38 2026 -0500

     exportfs/mountd/exportd: get export features from the netlink policy

steved.

