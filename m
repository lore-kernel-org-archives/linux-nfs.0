Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892771;
	b=vncGt1+4jzLQJcZqIGeJG1dxYarLuFhVDcdbb7QKXkcqrApeLjFtOWYVwTfrKonP4+0s
	 cBXzmIlveh67uR3A+85l0O2cWAuEj8UsHEvDbvpIW/vnXrSPSqMeM0rB2d7Tszy1U+qH1
	 fVX9zlDAZwYjIMRIC+ETeuNT5d3THy1ZsD6w+JVF/Xk7kL9Csd8vxNw4CxjlRbNKPwBvJ
	 ulYigxqjdHAHPQO3eclSyJt8Xvw/CBbiFxgWtF+t1K909xB4Tv4H/zTRM3rrlmtta3MLE
	 2WyqnhGtCN3uZzNx1OgK9mQQr/3SdbYmgN1MmN+fyVili4RGhIMa3VZCDH5YVw77/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892771;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E91g7L+rsmqsM3abvkVzSoqMdc/G3guG6D8TJukretE=;
	b=vpOfWupwk0biJCW2ebr7oOQZH328QeW1gV3NVXUrm956hfkKoqu8CnBdHD4clUqia/m5
	 7wuV5xiEpuiiqPN2JA2jJRpOcDofqdOV2QRiZG+APKo30uboLaTt/PKcSwG7rIpk41Bnr
	 FP8H3/meUbQwwR7TZVJ+NjzMTg6OgO9/bGbQFcD5riiPYXG9zADIdHByX8idl1NN8K61X
	 4+vw5H4yfR4zQ5Ea2rKEoegcl/e8d1+X73TBTQpTQl3yp039G2bOhT1xNikOGfNBMWrpm
	 8nmFdzxqAdcbXCXakpazI4bkwoBmMp/S9RdGKh9I3siqzWY+PbwMe3M7IWfmvEtZB4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh0jCjY8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBEE8606A325;
	Thu, 10 Dec 2026 08:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh0jCjY8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19F8D1F00A06;
	Thu, 10 Dec 2026 08:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892771;
	bh=E91g7L+rsmqsM3abvkVzSoqMdc/G3guG6D8TJukretE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hh0jCjY8dNPk7AfofON2VGj3qc+PlDvbf1SVG1wi+ZukEHueNkkmNma77ACZ2TatJ
	 zb25GXWThT3fPkmu1mqh24f0lWz7Vhf11xgw+Gd6oo7L6latDbAvq7EHh57QrK+7dE
	 0ojgf07VIie3GJvtVvOhIt2CR9pBPo2dsgWxCoxWRWlXxNSDB9sOzvDqfno+1sGg0L
	 U/IXp9oeS5dV5+8JG3HjkPFXFY9o6OR7eDrDbXSh1iYbNaFlqA4A33yj2lGC7ktObE
	 hW7kZQPqoToi8XypzdVUlVucvxGJbvPo8Rlt6EZ/H06K5MmRlVZY20nBKpDhi6Yq5e
	 AJEk0Gp0vtb9A==
Date: Thu, 10 Dec 2026 09:52:27 +0100
From: Christian Brauner <brauner@kernel.org>
To: Jan Kara <jack@suse.cz>, Konstantin Adzer <info@massivetech.ru>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Dan Williams <djbw@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, Eric Van Hensbergen <ericvh@kernel.org>, 
	Latchesar Ionkov <lucho@ionkov.net>, Dominique Martinet <asmadeus@codewreck.org>, 
	Christian Schoenebeck <linux_oss@crudebyte.com>, David Sterba <dsterba@suse.com>, 
	David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>, 
	Luis de Bethencourt <luisbg@kernel.org>, Salah Triki <salah.triki@gmail.com>, 
	Chris Mason <mason@kernel.org>, Ilya Dryomov <idryomov@gmail.com>, 
	Alex Markuze <amarkuze@redhat.com>, Xiubo Li <xiubo.li@clyso.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jan Harkes <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, 
	Nicolas Pitre <nico@fluxnic.net>, Tyler Hicks <code@tyhicks.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>, 
	Sandeep Dhavale <dhavale@google.com>, Hongbo Li <hongbohbli@tencent.com>, 
	Chunhai Guo <guochunhai@vivo.com>, Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Andreas Gruenbacher <agruenba@redhat.com>, 
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Mikulas Patocka <mikulas@artax.karlin.mff.cuni.cz>, 
	David Woodhouse <dwmw2@infradead.org>, Dave Kleikamp <shaggy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Tejun Heo <tj@kernel.org>, Trond Myklebust <trondmy@kernel.org>, 
	Anna Schumaker <anna@kernel.org>, Ryusuke Konishi <konishi.ryusuke@gmail.com>, 
	Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
	Joseph Qi <joseph.qi@linux.alibaba.com>, Heming Zhao <heming.zhao@suse.com>, 
	Mike Marshall <hubcap@omnibond.com>, Martin Brandenburg <martin@omnibond.com>, 
	Amir Goldstein <amir73il@gmail.com>, Anders Larsen <al@alarsen.net>, 
	Paulo Alcantara <pc@manguebit.org>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Bharath SM <bharathsm@microsoft.com>, Phillip Lougher <phillip@squashfs.org.uk>, 
	Zhihao Cheng <chengzhihao1@huawei.com>, Jori Koolstra <jkoolstra@xs4all.nl>, 
	Damien Le Moal <dlemoal@kernel.org>, Naohiro Aota <naohiro.aota@wdc.com>, 
	Johannes Thumshirn <jth@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, linux-doc@vger.kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, v9fs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-afs@lists.infradead.org, linux-kernel@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	ceph-devel@vger.kernel.org, codalist@coda.cs.cmu.edu, ecryptfs@vger.kernel.org, 
	linux-erofs@lists.ozlabs.org, linux-ext4@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net, fuse-devel@lists.linux.dev, gfs2@lists.linux.dev, 
	linux-um@lists.infradead.org, linux-mtd@lists.infradead.org, 
	jfs-discussion@lists.sourceforge.net, driver-core@lists.linux.dev, linux-nfs@vger.kernel.org, 
	linux-nilfs@vger.kernel.org, ntfs@lists.linux.dev, ntfs3@lists.linux.dev, 
	ocfs2-devel@lists.linux.dev, devel@lists.orangefs.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, cgroups@vger.kernel.org
Subject: Re: [PATCH 3/3] fs: return ERR_PTR() from iget_locked() and friends
Message-ID: <20261210-kehrt-robust-unsummen-cc9d9d47c3b2@brauner>
References: <cover.1796132090.git.info@massivetech.ru>
 <367d7105e3efbc364ff4feb2facd723ad5ab0cc3.1796132090.git.info@massivetech.ru>
 <lsd3en6lubxzyaflppzwrtbvauggsvtt4735hxkqle6dfvu23v@inmq34ff5a73>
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
In-Reply-To: <lsd3en6lubxzyaflppzwrtbvauggsvtt4735hxkqle6dfvu23v@inmq34ff5a73>

On Wed, Dec 02, 2026 at 12:29:04PM +0100, Jan Kara wrote:
> Thanks for the patch! How did you generate it? I'm just slightly worried
> that merging this is error prone - if this patch races with anybody adding
> new user of these converted functions, we'll get mostly silent breakage.
> More robust would be to add a newly named function like iget5_locked_err()
> and iget_locked_err(), convert everybody and remove old functions, and then
> in the next release rename iget5_locked_err() and iget_locked_err() back.
> But I'm not sure if it's really worth the hassle - we don't get that many
> new iget users. I guess up to Christian how he feels about merging this.

That is an insane Cc/To list...

Whenever feasible we won't do incremental conversions anymore. Part is
LLMs now and the other part is that the actual conversion never happens
and we sit around with gazillion helpers. Let's just convert everyone in
one go. We don't get many new iget users. A new caller that still checks
for NULL is easy enough to catch in -next. I'd rather not carry *_err()
variants and then have the pinky-promise to fix it later.
