Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854886;
	b=wCcVTwQ5Abm0XhBa4b/OhEKWGzIdAfnQRzi3BUDtInyQRmLuEVC/6mcwFb13HcO9yA+3
	 ogWvv4SmzRLr+lfb0VK8p3aPCAPbgF40+mkSmbx6FQ1L8BmD5esnRVKQrc/o4GRj8Eqxq
	 w/PgrC0IwYNbA/siqZnH3ctRWG/YinqJ4IVZYRArGQe9MHKby2raQUh8uI7WJkpbHQNjc
	 SeFO7p9S2vsQbVNUeZfU5t3jqajCErh47FRCRnTJZaK+D+DRG9VLbMASLQ+Rs6LfUr/Jr
	 0dzVyG0f4p+Rq+0/gkaBcHyoDThbaVhwV01Evi7WkFgh51y08Gv4Xx/VZmA3/w5a/Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854886;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date;
	bh=nnRzmposTtFAtkct+fjP4uxvzOrzEavv3+FwKtpFtXY=;
	b=EDRORw9/wdNG1p33G6AZgAcUuFxZrskT7JPUPg6N1u4puSWXCZ5qdiW9i1cWI4VNpptV
	 fFMUmXBEa0/AZt2saLr2vn/8i0UQ9L9Id1WN3a0cjUur9pOYPv5Y1DahOGhjvB1kU/WZq
	 xqxm7PGNNmzTm3yofKqaXdk8FKAMhJPZRvEfA4b2+MutMzS1h5FPqa54WbLWJDuZqQSR9
	 KTWs/4qjC4iOnuYVvGo26axeAJhqmneQx7Udwo/MeycDJzmHGbKUJkWZxYZD892VK7izF
	 AX7geeBHosr7Op1e53zuxoH3uqGLmY9gU+KqVjnpWAfAsiIYFkU3p9+EpkgSxY/lKFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vC3Z7aE8;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62462606A31A;
	Mon, 21 Dec 2026 12:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62462606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vC3Z7aE8
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 2BBC8C9336; Mon, 21 Dec 2026 21:08:04 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797854884;
	bh=nnRzmposTtFAtkct+fjP4uxvzOrzEavv3+FwKtpFtXY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=vC3Z7aE8lPPXqRr5QKwj8ZtoH7+8LpdHjaoDuVqqLaDS9GD+RApdLfHLnbltndff8
	 F9uAanzd8pQQhElepYn7nd838AjX+59F9sD13Qrsoors0pmusSA0+Rioe5DOls1FmQ
	 RNKNQo9w3MLNMCa5rF1OvMm6Nf6VDUK4+Gw3Do8pv6EnYA55KmABjVqfQwLk+HAyPU
	 EjAfcEtKRfR+g2TzSfkX1EPF6VlZ8FhQp9Sp1H+UNRIvbNrrTWaxYPkBhejhPm8Ewv
	 6aR645/WlXVcmcZTAD6OHV9M+TtNm33gYoY39Mzoee03ptc5Qjk/DXE5yCuPGbVD0M
	 UD4cvOHrYrzOA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Mike Owen <mjnowen@gmail.com>
Cc: Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, Andreas Gruenbacher <agruenba@redhat.com>, "J. Bruce Fields" <bfields@fieldses.org>, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
Message-ID: <20261221-acl-reply-owen-1@snowrabbit.org>
In-Reply-To: <CADFF-zc6WX=xjb1QkzNsJ8UvjmZE+M0zVpH-Ex0KE7sB9hpdRQ@mail.gmail.com>
References: <20261217113808.16536-1-zakinko@snowrabbit.org> <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org> <20261218-acl-reply-jlayton-1@snowrabbit.org> <CALWcw=EWkgPGdg2tAU9Egj=3XP8awv8G6jf-BsfGwUGkX3AUvA@mail.gmail.com> <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com> <CALWcw=FvoUpC_4RbGSeSDTW0-czCnyuitnYv4GwJyjZM-6=x_g@mail.gmail.com> <CADFF-zc6WX=xjb1QkzNsJ8UvjmZE+M0zVpH-Ex0KE7sB9hpdRQ@mail.gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Mon, 21 Dec 2026 21:08:04 +0900 (JST)

On Thu, 17 Dec 2026 at 18:15, Mike Owen wrote:
> FWIW, pass-through native v4 ACLs working in the re-export use-case
> would be awesome to see!

Thank you, that is good to hear. v2 is out now:
<20261221112732.23296-1-zakinko@snowrabbit.org>

I tested re-export with knfsd exporting an NFSv4.2 client mount of
another knfsd on the same machine. An ACL set through the re-export
reaches the origin server and reads back the same on both mounts, the
NFSv4.1 dacl and sacl attributes go through as well, and so does an
ACL of 500 ACEs. The origin in these tests is Linux knfsd; I have not
tried a third-party server yet.

Thanks,
Showta
