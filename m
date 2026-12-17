Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529664;
	b=T8/U2df/W+bNOWBxGjMrub0CYRg7SZysDoeIUKC/7BDuBgy2h3hWZ8CfA2y9iyMEisBj
	 +0A2va71b/YFK7iK8dWKCLXru2InOZVfmNj9zK4zoodu//IIMgnz9ljcL++wZWa1gOY+2
	 ahKc5eJYZHMJXU9T32J/WiZdz3YCNLu2obBb15/LGLBEZMtfOJMGa3ddgCknNowFjBqvx
	 q/ybR3nz1whxTATEIMJlbSkmytGu94If/t9PR8uWVJWuTii1vrk6rqHZbNRHwkAm0xjso
	 bZsAvJ+AQhzwHvcokZsCC1oKimB9rLv+9j3puhxkj1N3Il7ZiSibdJJhbO+vOJhUX/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529664;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Date;
	bh=TUfS3Ll1Jdb4iMkQsfJ29GVJJ+D1d8MjP9AmVFmdFTE=;
	b=vgVWV4+4jlThFTa73kmnyp37XcqBKwhJQzmKN+ODrMDb8a0tYNy7Po9sO8HcEgCid4Bq
	 r+Fn+gwtPQWscMmgOxoyXlVi75RYt0j5E/rfklEUxo+ZWVhrOQ1SEpHzk09/5avgmWM6y
	 its4QNqZL6CH3na/Glu57zE/BkFqQVjoLdt59JEmEftKUF0HPNxGOOA6zZnYL/I6fCWEw
	 AJeQ4d3Tx+vSmQAhfZdbGVMt7a9LAxNtM5EK5ZU0EsJ5U3zZ/FKeCvZ0EHe9RAT3F4U2x
	 BqR3AGz0OA27EmwnyYEmtrIxZXPiQm/HP2kiHlQV2wKKaNKA+bba6qq/q6MUjWKW7ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DA0B606A32E;
	Thu, 17 Dec 2026 17:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA0B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id CF1ADC9019; Fri, 18 Dec 2026 02:47:42 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, cel@kernel.org, neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, trondmy@kernel.org, anna@kernel.org, agruenba@redhat.com, bfields@fieldses.org, zakinko@snowrabbit.org
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
In-Reply-To: <20261218-acl-reply-jlayton-1@snowrabbit.org>
References: <20261217113808.16536-1-zakinko@snowrabbit.org> <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org> <20261218-acl-reply-jlayton-1@snowrabbit.org>
Message-ID: <20261218-acl-reply-jlayton-2@snowrabbit.org>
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
Content-Transfer-Encoding: 7bit
Date: Fri, 18 Dec 2026 02:47:42 +0900 (JST)

On Thu, 2026-12-18, Showta Ishizaki wrote:
> If you would rather keep it to nfsd until those are worth discussing, I
> can rework this round around export_operations.

Please disregard this. Chuck pointed out that export_operations hooks
for NFSv4 ACLs were proposed and NAK'd earlier this year, in Mike
Snitzer's passthrough series. I have replied about that in the other
branch of this thread.

Thanks,
Showta
