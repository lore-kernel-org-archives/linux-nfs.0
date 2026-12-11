Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024068;
	b=OdoBXovzb8U7xu6qRXuCEUjYsZoFcDCLUsi7M2X1RiSQmKIwH99Ah3QyELNMjwOXTvIU
	 gmXFB+b0G2a6JLsJ+wAl+EHpXXrdLw6vGjP8pgsOiiuU7BxXpGIDHLt6N02ohaBCfX1/v
	 dV1y9H9EIF7PG+x2I4Hh1wvzkrxeP1Jg9x+GGzMqNjY83+NMvIJj+ludg77fc8DCd1Jar
	 8U4VyDxs+Vlt1deo0PoIOTSUESJcQj1ZRrk32dashv3hvp+o4HyeBlcI5ZcaoXAlQrdoZ
	 qnpByyEolx82NKIEQC0V28efqMIHZ0wCFowyZ/vfkXqYnt6ZUlly21a8xnZqdEKRUew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024068;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=g9++4ohTxSvhiadwE5oaCwoa6OwZa0ZeZMICi3Jjojg=;
	b=mePCTdWw/ZcBREMFhZ1o9VOdE9ONa0es7wUKQlQtsTZb8fzQH2ssNg1+lrYoR3elyidZ
	 Jr3vQiRJRhKdq8sHFmu0k4CPTvaZYtrkJkrPnuvxc5rEjmwhR4N3/WInTPPuR6m/mDLUI
	 CasU5DRs0ARpeM8wPwtACgdmzGY+yzJNY68XlrzOzof9cmSwDteToebFCdvz4AatiZPG0
	 jClS+4IUp3hMC/qQf1pChkXCEmNsNO8drS5OxIOTWXwpX7hocjqxg5yfGM0071GjTwY64
	 qHwREd949BzvDLuf+0eW09i6xutt6qjyaffjryAFiDeV9BIf7CqlJNNf2ID/PgH9lWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQ3XsuyC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CE3606A31A;
	Fri, 11 Dec 2026 21:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQ3XsuyC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E457C1F01562;
	Fri, 11 Dec 2026 21:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024067;
	bh=g9++4ohTxSvhiadwE5oaCwoa6OwZa0ZeZMICi3Jjojg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZQ3XsuyC7LeDvXfWMwY8gMWrKCOFn5oSYbsRz3q1G63ygBhYPi5v60Cy9jeNnE4+w
	 IN4WROk4P2eBK9dmXeOs56WOZUQ0odj8hW5hdXXLZCrWt6TovQ/Q0L/ffowATXrACu
	 tNhg+H2UvZC/YRraEg4v/bldkbZ6J9GFh+nJfo6FH5l0IlyRn14VOoxtfGNdPGlxw1
	 dIM1XmphSXyZ9KHn20qfw+pXaBaIPgsMg7lApBp/bHf1ad1YcuLHRWv6Ui93sL4/mq
	 2tRykJdpCGEf+9gyc+BLv3qpPvzpE/QCakeKjkOL627Hc4kxEMWwyZDU9KJJyt6XAv
	 CQte2SLSeoX6A==
Date: Fri, 11 Dec 2026 22:21:01 +0100
From: Christian Brauner <brauner@kernel.org>
To: David Howells <dhowells@redhat.com>
Cc: Paulo Alcantara <pc@manguebit.org>, 
	Matthew Wilcox <willy@infradead.org>, Namjae Jeon <linkinjeon@kernel.org>, 
	Marc Dionne <marc.dionne@auristor.com>, Stefan Metzmacher <metze@samba.org>, 
	Eric Van Hensbergen <ericvh@kernel.org>, Dominique Martinet <asmadeus@codewreck.org>, 
	Ilya Dryomov <idryomov@gmail.com>, netfs@lists.linux.dev, linux-afs@lists.infradead.org, 
	linux-cifs@vger.kernel.org, linux-nfs@vger.kernel.org, ceph-devel@vger.kernel.org, 
	v9fs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Christoph Hellwig <hch@infradead.org>
Subject: Re: [PATCH v19 04/17] netfs: Add some tools for managing bvecq chains
Message-ID: <20261211-erneuerbar-einchecken-modem-d4a0caf31b33@brauner>
References: <20261119083851.3306418-5-dhowells@redhat.com>
 <20261119083851.3306418-1-dhowells@redhat.com>
 <3331436.1795088959@dhowells-thinkpadp1gen8.rmtgb.csb>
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
In-Reply-To: <3331436.1795088959@dhowells-thinkpadp1gen8.rmtgb.csb>

On Thu, Nov 19, 2026 at 11:49:19AM +0000, David Howells wrote:
> If you pull this patch, can you apply the attached diff to it to fix some
> issues that Sashiko brought up[1]?

Done. Folded into the patch on vfs-7.5.netfs now.
