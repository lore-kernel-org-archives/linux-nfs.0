Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932456;
	b=t71GagA3XW10FydkpKPC2Qs+5HoEPfcde8y/7bMhoT9UiAK8GBsNGBgvNsxxEBh0e0Xt
	 00CMB+QvJMkpT8Kqq6t8V0W21OuXJW4l9qgWukNXv2+5j5c1iCRde8dJtRbIB3PX1WOXP
	 /NOGsYfUQjGUrOp46KL6vhgW3zAFQfgH5KnzjC49rhJGqh7cxZfGNKLjkKRxw468X3l7/
	 SYOvqjWDPe/DyPMsxYPLz7BsOB0YEFuDdZ4eiDdfTGA02pbDkm80jTbDmeZwT9UkQ4XQE
	 1VtC8N35FEOUxD6IHWbfU5dgJoareCSm7vEzbjT8ojm3QPmKgmvh7SRrIuA6+0Psz9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932456;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=HsHO/KVAmWlEvrqwZ5ZksTiVwjEe5GX3gmyZnWJObgo=;
	b=PjBwwRrxa8aImWk+rMmQZ7Wta0D1hUut2IouFDBO8ivW4gUwY8s5FqUqIf850AYQK+8M
	 LRf+zj+gO+SCiDaqFaPkrXzJuA76LfuhtRpbuAyJ93i8MSgaNAh3fUBdhDm9RdE03jMMs
	 u85P7FXWhtSfB65yhw8qOXZEc99OvyuMN0gw1zj486koT7RR42arqm0vJv375vBPdcydz
	 mVTkA/LEyBl3jEa3wujdmUlpv0Le+li2zJih/3Q3jsFTcjxLaokT9DALAZYvXCZZVrsrA
	 H6w4DyTrXgcuW352y9qs/v6p7nwdnUusL6CMZoO7c4CkKVDd1ShmGUBRYla8hvglV8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="t/t4Bp8F";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67027606A31A;
	Thu, 10 Dec 2026 19:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67027606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t/t4Bp8F
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A5F0B1476;
	Thu, 10 Dec 2026 11:54:11 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2AD8C3F7B4;
	Thu, 10 Dec 2026 11:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796932454; bh=YYpsp9MKFNRvEUktYSHvdOUD0gCacQ0heDVgEsXRmXM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=t/t4Bp8Fs9otuYTttxnM9dIolgIUB46TVkOiGRL9eXHJbr21jFLXLrcpc0SXhRClq
	 cpPiUPISSBUYIbqVY8RPNikpcu6yLyfrmQL88I75K9GwyNES/DRq1SmrPbFooI0Y0g
	 lP+/Btbz0tmPcFjFDiRsT5gjzpcFLMmSHlrMhiT4=
Date: Thu, 10 Dec 2026 19:54:09 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Byungchul Park <byungchul@sk.com>
Cc: chuck.lever@oracle.com, jlayton@kernel.org, neil@brown.name,
	okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com,
	trondmy@kernel.org, anna@kernel.org, linux-nfs@vger.kernel.org,
	max.byungchul.park@gmail.com, ysk@kzalloc.com, yeoreum.yun@arm.com,
	kernel_team@skhynix.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] SUNRPC: relocate struct rcu_head to the first field of
 struct rpc_xprt
Message-ID: <axsDYYDhds_qkJtc@e129823.arm.com>
References: <20261210043318.67781-1-byungchul@sk.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210043318.67781-1-byungchul@sk.com>

LGTM.

Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>

On Thu, Dec 10, 2026 at 01:33:18PM +0900, Byungchul Park wrote:
> While compiling Linux kernel with dept on, the following error was
> observed:
> 
>    ./include/linux/rcupdate.h:1084:17: note: in expansion of macro
>    ‘BUILD_BUG_ON’
>    1084 | BUILD_BUG_ON(offsetof(typeof(*(ptr)), rhf) >= 4096);	\
>         | ^~~~~~~~~~~~
>    ./include/linux/rcupdate.h:1047:29: note: in expansion of macro
>    'kvfree_rcu_arg_2'
>    1047 | #define kfree_rcu(ptr, rhf) kvfree_rcu_arg_2(ptr, rhf)
>         |                             ^~~~~~~~~~~~~~~~
>    net/sunrpc/xprt.c:1856:9: note: in expansion of macro 'kfree_rcu'
>    1856 | kfree_rcu(xprt, rcu);
>         | ^~~~~~~~~
>     CC net/kcm/kcmproc.o
>    make[4]: *** [scripts/Makefile.build:203: net/sunrpc/xprt.o] Error 1
> 
> Since kfree_rcu() assumes 'offset of struct rcu_head in a rcu-managed
> struct < 4096', the offest of struct rcu_head in struct rpc_xprt should
> not exceed 4096 but does, due to the debug information added by dept.
> 
> Relocate struct rcu_head to the first field of struct rpc_xprt from an
> arbitrary location to avoid the issue and meet the assumption.
> 
> Reported-by: Yunseong Kim <ysk@kzalloc.com>
> Signed-off-by: Byungchul Park <byungchul@sk.com>
> Reviewed-by: Jeff Layton <jlayton@kernel.org>
> ---
>  include/linux/sunrpc/xprt.h | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/sunrpc/xprt.h b/include/linux/sunrpc/xprt.h
> index f46d1fb8f71a..666e42a17a31 100644
> --- a/include/linux/sunrpc/xprt.h
> +++ b/include/linux/sunrpc/xprt.h
> @@ -211,6 +211,14 @@ enum xprt_transports {
>  
>  struct rpc_sysfs_xprt;
>  struct rpc_xprt {
> +	/*
> +	 * Place struct rcu_head within the first 4096 bytes of struct
> +	 * rpc_xprt if sizeof(struct rpc_xprt) > 4096, so that
> +	 * kfree_rcu() can simply work assuming that.  See the comment
> +	 * in kfree_rcu().
> +	 */
> +	struct rcu_head		rcu;
> +
>  	struct kref		kref;		/* Reference count */
>  	const struct rpc_xprt_ops *ops;		/* transport methods */
>  	unsigned int		id;		/* transport id */
> @@ -317,7 +325,6 @@ struct rpc_xprt {
>  #if IS_ENABLED(CONFIG_SUNRPC_DEBUG)
>  	struct dentry		*debugfs;		/* debugfs directory */
>  #endif
> -	struct rcu_head		rcu;
>  	const struct xprt_class	*xprt_class;
>  	struct rpc_sysfs_xprt	*xprt_sysfs;
>  	bool			main; /*mark if this is the 1st transport */
> -- 
> 2.17.1
> 

-- 
Sincerely,
Yeoreum Yun
