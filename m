Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.108.82.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125861;
	b=m+iFZLMA0BuL0qC4vMVoKmbM4nv0tXslzNQWKdqtUt+kSCUfg8tgflWGcInUoqLsi0F6
	 M0PM8lxqo3swf04VrBzr8Mj6+Wk0Ri4tLeuMMxGtccymGcYpcx8yZg7dJiGJbYgKIJmje
	 HIvvgjvq/vrX6hV3095yoBTRBYs5vTUEA5dSDUF3HY9YN5WH7pC+OMmpngMQWfVnwDZs+
	 UpEhbiDNC/rZZhdVSx1BB5wBGlr+CnEPWz38sDEB3M9nFaqR9dhuK0hW80ba8mmt40RDQ
	 w9gJxJrGvKOanK+NY2LjaO+SNz9hM0unEwncauxy/GmW7a7KmSpKjmPFrRkNzv2BCtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125861;
	h=DMARC-Filter:DKIM-Signature:Received:Date:Message-ID:From:To:Cc:
	 Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z7/Xe324EH8Z2QwkTvNQ+hpokJTYC+UTMoSC2Oq7mcM=;
	b=Nk0UriqbjtTb4SleyovKJz9FGx3sioOuiB4ILaSoAeLWar6NHM3SQanPWOurg3XvtJvt
	 EKyGIg2Dn3PIaCkZvWPJ/7zgJtBnsmLae8z2xVHfsDfzONemybJ7FpZKUv/+CHYC2SkmW
	 cuE1gP52zucOrZpNpNH6mTp3tmZweH5GZmZ+QXUgATEzHwWdZ6nYAnIgu9fetp7lxkDvu
	 neHSdEMp6j/k1SxKhLFlOU8AiLk7ddlYlz3nHRUn4yPrgBeatST0u74+NjBZkJ+3XlzlK
	 fgQyagmKRDny/rf/fBFb0pTZvILtZbQoI6qtQmS6+HpYjZ4hIboloEvdieqGJUHOUVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=massivetech.ru;
	spf=pass smtp.mailfrom=massivetech.ru;
	dkim=pass header.d=massivetech.ru header.i=@massivetech.ru header.a=rsa-sha256 header.s=dkim header.b=sKapRT6e;
	arc=none smtp.remote-ip=89.108.82.222
Received: from mail.shopvds.ru (mail.shopvds.ru [89.108.82.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B92606A31A;
	Tue,  1 Dec 2026 11:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=massivetech.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=massivetech.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=massivetech.ru header.i=@massivetech.ru header.a=rsa-sha256 header.s=dkim header.b=sKapRT6e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=massivetech.ru; s=dkim; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Subject:Cc:To:From:Message-ID:Date:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=z7/Xe324EH8Z2QwkTvNQ+hpokJTYC+UTMoSC2Oq7mcM=; b=sKapRT6eNVtBY0gCN/8HMiRelO
	9iZ2ShUiwUiAiac4aI32oZG+dT0CkHsHJIJdPjdbjFlOo0xQXI/wDVFvd99LE2kPgVLBOyzQAczLO
	g5cwXhZZPo8MD0bZlnOsTcqDlCAsldlSbAvUqkhk8rLQ9KH9PJqEZKDhtlhFMuJLGVIezGAtKSBF5
	RbisXBiXLtH0EeIqa5+jbtOhcCY91W/RjfRVox8a218JBfzkC0wEyiEa48t/vpcSHRGSf4pCz7hGv
	H0qUo3EFpIjxHgS9aA48dRq4y1XkUlr9VTYnsKuP6hrhSTQgMv/vfl5HZzgd4mZSO22u79aC99Iqc
	UtDC5ygg==;
Received: from root by panel.shopvds.ru with local (Exim 4.97)
	(envelope-from <info@massivetech.ru>)
	id 1xYMNf-0000000EVLO-2lHM;
	Tue, 01 Dec 2026 14:50:43 +0300
Date: Tue, 01 Dec 2026 14:50:43 +0300
Message-ID: <179612584364.3457081.15142720814992093613@massivetech.ru>
From: Konstantin Adzer <info@massivetech.ru>
To: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>, Mateusz Guzik <mjguzik@gmail.com>, "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>, Amir Goldstein <amir73il@gmail.com>, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org, linux-nfs@vger.kernel.org
Subject: Re: iget_locked() reports -ENOMEM for an inode that is being created
In-Reply-To: <20261201-advent-fahrkarte-zierlich-b5b73df9e312@brauner>
References: <CAF-fXycihpLa15gOKJqx0OcXtv657e-Hr2Da97i-3=BdxCacQw@mail.gmail.com> <20261201-advent-fahrkarte-zierlich-b5b73df9e312@brauner>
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

On Tue, Dec 01, 2026 at 12:17:13PM +0100, Christian Brauner wrote:
> On Fri, Nov 27, 2026 at 10:06:46PM +0300, Константин Адзер wrote:
> > (January 2014). Would you take such a conversion, or would you rather
> > handle I_CREATING differently?
>
> Sounds ok. Your mail never made it to the lists because it was sent as
> HTML. Please use plain text.

Thanks, and sorry for the HTML. Resending the original report below as
plain text from my work address, so that it reaches the lists. I will
prepare the ERR_PTR conversion and send it as a series.

open_by_handle_at() on ext4 fails with ENOMEM when the handle points
to a deleted file whose inode number is being reused by a file under
creation at that moment. Memory is not short; the expected error is
ESTALE.

We hit it in a fanotify (FAN_REPORT_FID) scanner that opens event
files with open_by_handle_at(): a share of events for short-lived
files fails with ENOMEM, while bpftrace shows no failed alloc_inode().

The path, unchanged in v7.4-rc4:

  ext4_fh_to_dentry()
    ext4_nfs_get_inode()
      __ext4_iget(..., EXT4_IGET_HANDLE)
        iget_locked()
          find_inode_fast()  -> ERR_PTR(-ESTALE), I_CREATING is set
        iget_locked()        -> NULL
      __ext4_iget()          -> ERR_PTR(-ENOMEM)

find_inode() and find_inode_fast() return ERR_PTR(-ESTALE) for an
I_CREATING inode, but iget_locked(), iget5_locked(),
iget5_locked_rcu() and inode_insert5() turn it into NULL, which
callers can only read as -ENOMEM. Commit c2b6d621c4ff ("new
primitive: discard_new_inode()") left this for later:

  iget_locked() treats finding an I_CREATING inode as failure
  (-ESTALE, once we sort out the error propagation).

Every filesystem that creates inodes with insert_inode_locked() or
insert_inode_locked4() and looks them up by number through these
helpers follows the same path; I have tested only ext4. nfsd keeps
-ENOMEM from exportfs_decode_fh_raw(), so an NFS client gets a
jukebox/DELAY error and retries instead of getting a stale handle.
Lustre has hit the same ENOMEM in ldiskfs (LU-15754).

Reproducer, run as root on an empty ext4 directory:

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

int main(int argc, char **argv)
{
	long estale = 0, enomem = 0, other = 0, opened = 0;
	struct file_handle *fh;
	int mount_id, mfd, fd;
	time_t end;
	pid_t pid;

	if (argc != 3) {
		fprintf(stderr, "usage: %s DIR SECONDS\n", argv[0]);
		return 2;
	}
	if (chdir(argv[1]))
		return perror("chdir"), 1;

	fh = malloc(sizeof(*fh) + MAX_HANDLE_SZ);
	fh->handle_bytes = MAX_HANDLE_SZ;
	fd = open("f", O_CREAT | O_EXCL | O_WRONLY, 0600);
	if (fd < 0 || name_to_handle_at(AT_FDCWD, "f", fh, &mount_id, 0))
		return perror("name_to_handle_at"), 1;
	close(fd);
	unlink("f");

	mfd = open(".", O_RDONLY | O_DIRECTORY);
	pid = fork();
	if (!pid) {
		for (;;) {
			fd = open("f", O_CREAT | O_EXCL | O_WRONLY, 0600);
			if (fd >= 0)
				close(fd);
			unlink("f");
		}
	}

	end = time(NULL) + atoi(argv[2]);
	while (time(NULL) < end) {
		fd = open_by_handle_at(mfd, fh, O_RDONLY);
		if (fd >= 0) {
			opened++;
			close(fd);
		} else if (errno == ESTALE) {
			estale++;
		} else if (errno == ENOMEM) {
			enomem++;
		} else {
			other++;
		}
	}
	kill(pid, SIGKILL);
	waitpid(pid, NULL, 0);
	printf("ESTALE %ld ENOMEM %ld other %ld opened %ld\n",
	       estale, enomem, other, opened);
	return enomem != 0;
}

Ubuntu 7.0.0-43-generic, fresh ext4 on a 64M loop device, 10 seconds:

  ESTALE 3046044 ENOMEM 424556 other 0 opened 0

Not done: I have not run a mainline kernel, and I am not sending a
fix. A proper fix makes iget_locked(), iget5_locked(),
iget5_locked_rcu() and inode_insert5() return ERR_PTR() and converts
their callers: 62 call sites in 42 filesystems and drivers/dax, plus
insert_inode_locked4(), which calls iput() on the result of
inode_insert5(). Al suggested ERR_PTR-returning iget variants in his
reply to "[PATCH] befs: iget_locked() doesn't return an ERR_PTR"
(January 2014). Would you take such a conversion, or would you rather
handle I_CREATING differently? Mateusz's "buggered I_CREATING
implementation?" thread (September 2025) proposes I_DISCARDED for the
same code.

This report was prepared with an AI assistant (Claude Code, model
claude-opus-5-5): it traced the path with bpftrace from the ENOMEM
errors in our scanner logs, wrote and ran the reproducer and drafted
this mail.

Thanks
