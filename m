Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091743;
	b=hB0xNOFbNjXHeQK3ac8fa6AeywRqDKjYxwcR9JEjV/I8AHYSP+p3wS70VDbjRCcmwitA
	 FP9+nla35FsqQoq4iGXc9cv9Fyz7e+nIHNDUYW8uSx7kHT8L/nucOIVMwVeLkQ2BAv+p2
	 FIRjh3fMyQ+l4Wv7lUJ55j7NefgJAKwBjJeTzn6U1y/KhORigOmrvF9vrItLDQG1+0M6H
	 anzd0ucULKsevFZdC0Rth9I+7U0dhMhGjBqYhTOWuWPAe78KrMTaTxzOlDspA8y1xn/y3
	 KtK1QNeZXiaLSMW6R+eRSD6i/pC6E8qKsJjkp/uFRANOMxJlQkY1W+ne8TCt5v4DLuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091743;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=v0NRaIf1dAXFY4Wl4xcB3svW02oK9UUPtDwHBqPksr8=;
	b=QJ3J2k3+bkTUiKPz127JI0k1z6dHD7YYTKWNM5lkm9PBuYQ1on74ltnR00WTPajK7Elv
	 6on8FOQsMRUHitv1F0oGt/qRwcZWPoEzxsj+m1UN94AFyc373I2YBOCJaO3tiM5ToBDt8
	 LESA5rfCEygnBYxujaBZGTOpkA117M25ntr/KWk93hzhx59dRGU0/L/D8K3OJXbivGvnM
	 /RFIND7krrbS6MK+hgGJl51NZeg/0Tw0+5M1890ogTIQ+lo3oZ5l3RtYz7FpvJOW1LDVJ
	 TtavDVg0tt5qDK+5Jh1cI06cYiBUU6o2fu5xrKZKSkjnhFmW5dNWYpC9ZwBm85sRLaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eu6PwZXE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4618D606A31A;
	Sat, 12 Dec 2026 16:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eu6PwZXE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE7DC1F00936;
	Sat, 12 Dec 2026 16:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797091742;
	bh=v0NRaIf1dAXFY4Wl4xcB3svW02oK9UUPtDwHBqPksr8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eu6PwZXEJiJdoG0e3ay3zmfxVtqUw2k4e+xf+tOowPgMUdJ38xRAWXE3yval0fAyp
	 UqhOyiJnnr9nIO2WTlSkIFwswV6HS7JYKuXAtk7Qx+5oMvwrW1c+IynfYbWF+z+Izn
	 8L45KNsX/jUvqaRkwuPLKmA9Mx31sOZuaPymrOWeDmXmXnSOO1Bjj/YTTSm0rYXNqw
	 wS9dF/jeQieGmlmN8ONHxL/SA7bToBIirDhnH76V2qyNFWMwvhD2naiTudrWK1PFfk
	 45Nv+MiAXRln05nOSFhdmZ/aAeog2uGLNNM4zDybfUO/swhyg/76pbDH3SJJGkdNJ1
	 sud3/QP+mN56Q==
Message-ID: <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
Subject: Re: [RFC PATCH] fs: report writeback errors to fsync after a
 synchronous write
From: Jeff Layton <jlayton@kernel.org>
To: Ding Feng <dingf3ng@gmail.com>, linux-fsdevel@vger.kernel.org
Cc: NeilBrown <neil@brown.name>, Christian Brauner <brauner@kernel.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Matthew
 Wilcox <willy@infradead.org>, Jens Axboe <axboe@kernel.dk>, Benjamin
 LaHaise <bcrl@kvack.org>, Trond Myklebust <trondmy@kernel.org>,  Anna
 Schumaker	 <anna@kernel.org>, Chuck Lever <cel@kernel.org>, Miklos Szeredi	
 <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, Tyler Hicks	
 <code@tyhicks.com>, Namjae Jeon <linkinjeon@kernel.org>, Jan Harkes	
 <jaharkes@cs.cmu.edu>, Dan Williams <djbw@kernel.org>, Vishal Verma	
 <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, Alison
 Schofield	 <alison.schofield@intel.com>, Andrew Morton
 <akpm@linux-foundation.org>,  Lorenzo Stoakes	 <ljs@kernel.org>, "Liam R .
 Howlett" <liam@infradead.org>, Suren Baghdasaryan	 <surenb@google.com>,
 linux-nfs@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	ecryptfs@vger.kernel.org, linux-cifs@vger.kernel.org,
 codalist@coda.cs.cmu.edu, 	linux-block@vger.kernel.org,
 io-uring@vger.kernel.org, linux-aio@kvack.org, 	linux-mm@kvack.org,
 nvdimm@lists.linux.dev, linux-doc@vger.kernel.org, 
	linux-ext4@vger.kernel.org
Date: Sat, 12 Dec 2026 11:08:54 -0500
In-Reply-To: <20261212150819.32498-1-dingf3ng@gmail.com>
References: <20261212150819.32498-1-dingf3ng@gmail.com>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-12 at 23:08 +0800, Ding Feng wrote:
> A synchronous write (O_SYNC, O_DSYNC, RWF_SYNC, RWF_DSYNC, or any write o=
n
> a sync mount or file) ends in the filesystem's ->fsync(), which advances
> file->f_wb_err. A later fsync() on the same open file then returns 0, eve=
n
> when the error belongs to an older write elsewhere in the file. The
> application blames the synchronous write and is told by fsync() that all
> data is safe, while the older data is lost.
>=20
> write(2) promises that writeback errors "will be reported by a subsequent
> fsync(2) (whether or not they were also reported by write())". Commit
> e6005436f6cc ("NFS: Don't report ENOSPC write errors twice") states the
> same rule for EIO.
>=20
> Add a second errseq cursor, f_fsync_err: the value of f_wb_err that the
> last file sync request reported. The next request returns the error if
> f_wb_err has moved on since, whoever moved it. The requests are fsync,
> fdatasync, msync, sync_file_range, and fsync through aio and io_uring.
> vfs_fsync_range() returns the same as before to its in-kernel callers.
>=20
> fsync() cannot tell whose data was lost, so it also fails once after a
> synchronous write that failed and was then retried with success. Two
> concurrent fsync() calls on one open file may both return the error.
>=20
> An NFS client still does not repeat ENOSPC, EDQUOT and EFBIG in fsync()
> after write() has reported them. As before, such an error can also hide a=
n
> EIO.
>=20
> msync() on overlayfs and Coda syncs the underlying file directly, so thei=
r
> ->fsync() marks an error that it returns as reported on that file too.
>=20
> Found with the help of our verification tool and the AI coding assistant
> Claude. Claude was also used to write the patch, the tests and this text.
>=20
> Link: https://lore.kernel.org/r/87fub75xxr.fsf@notabene.neil.brown.name
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>
> ---
> RFC because of the second cursor. In April 2017 [1] Jeff wrote "My feelin=
g
> here is that fsync should still report an error after a failed write, but
> maybe that's wrong?". Neil found that a "well defined error-return point =
in
> fsync feels like a nice design", but saw two ways to get it: write() fail=
s
> until fsync() is called ("probably bad"), or two counters in struct file =
("I
> don't like that much"), and went back to "Once is enough". In September, =
in
> the thread in the Link, Jeff wrote that "write(2) should never advance yo=
ur
> errseq_t cursor, so only an fsync will 'clear' an earlier error", and Nei=
l
> wrote the text that is now in write(2). This patch is the two counters. I=
f
> once is enough after all, I can send a fix for write(2) instead.
>=20
> No Fixes tag: before errseq_t, in v4.12, a synchronous write already clea=
red
> AS_EIO for the next fsync(). The promise in write(2) came with v4.13.
>=20
> A flag set by generic_write_sync() would be smaller, but an fsync() that =
runs
> between the advance of f_wb_err and the setting of the flag would return =
0.
>=20
> struct file grows from 176 to 184 bytes in my x86_64 config, within the 1=
92
> bytes of its cache-aligned slab object.
>=20
> Not fixed:
> - fsync() on overlayfs: a synchronous write reports the error through the
>   real file, and ovl_fsync() cannot tell an fsync() from an nfsd COMMIT.
>   Only the first should repeat the error: when I let COMMIT repeat the er=
ror
>   of a WRITE, the client dropped data that it now sends again. Should
>   overlayfs record the error in its own file when the write fails?
> - fsync() on eCryptfs: a synchronous write ends in ecryptfs_fsync() too.
> - fsync() on Coda, if its cache is on a sync mount.
> - In-kernel servers that sync a write and later flush the same file: ksmb=
d
>   and the nvmet and target file backends.
> - Errors that are not in wb_err, such as a failed flush of the disk cache=
, or
>   a failed FSYNC reply from a FUSE server.
>=20
> Tested on v7.4-rc5 in QEMU. On ext4, blkdebug fails every write to the fi=
rst
> block of a 32 KiB file. After a plain write to that block, sync(), and an
> RWF_DSYNC write to another block that returns EIO, the next call returns:
>=20
>                               before   after
>   fsync                       0        EIO
>   fdatasync                   0        EIO
>   msync                       0        EIO
>   sync_file_range             0        EIO
>   aio fsync                   0        EIO
>   io_uring fsync              0        EIO
>   fsync through overlayfs     0        0
>=20
> and the call after that returns 0. A raw block device gives the same for
> fsync. One thread repeating a write to the bad block and fsync(), against
> another repeating RWF_DSYNC writes on the same descriptor: fsync() return=
ed
> 0 after hundreds of 3000 failed writes before, and after none with the pa=
tch.
>=20
> Unchanged on ext4: a healthy file, fsync() with no synchronous write, a
> second open file, a file opened after the error was reported, and repeate=
d
> RWF_DSYNC writes with no fsync().
>=20
> On NFSv3, 11 sequences of plain, synchronous and direct writes to a serve=
r
> with a bad block and a full disk, with default, write=3Deager, write=3Dwa=
it and
> sync mounts, 13 runs on each kernel. fsync() now also returns the error a=
fter
> write() returned EIO, unless ENOSPC hides it, and after a synchronous
> O_DIRECT write, which returns success because nfs_file_direct_write() ign=
ores
> the error. No error that fsync() returned before is lost; with write=3Dea=
ger,
> timing decides on both kernels whether write() or fsync() returns ENOSPC,=
 and
> whether ENOSPC hides an EIO. COMMIT after another client's failed stable
> WRITE is unchanged, with ext4 and with overlayfs exported.
>=20
> Also new:
> - fsync() returns an error that was only reported to a loop device set up=
 on
>   the same open file.
> - msync() on overlayfs returns EIO after a synchronous write that failed.=
 An
>   msync() after an fsync() that returned the error still returns 0.
> - msync() over two files stops at the first one if it has such an error, =
as
>   it does for any other error.
>=20
> Not tested: other local filesystems, NFSv4 and DAX. Coda is only compiled=
.
>=20
> The patch applies to v7.4-rc6.
>=20
> [1] https://groups.google.com/g/linux.kernel/c/VN0zMe8swlw
>=20
> Reproducer, on two existing 32 KiB files whose first block cannot be
> written. Before the patch it prints:
>=20
>   /tmp/bad-older-fsync: fsync: Input/output error
>   /tmp/bad-older-write: RWF_DSYNC write at 16384: Input/output error; fsy=
nc: ok
>=20
>   #define _GNU_SOURCE
>   #include <errno.h>
>   #include <fcntl.h>
>   #include <stdio.h>
>   #include <string.h>
>   #include <sys/uio.h>
>   #include <unistd.h>
>=20
>   static void run(const char *path, int dsync_write)
>   {
>   =09struct iovec iov =3D { "BBBBBBBB", 8 };
>   =09int fd =3D open(path, O_RDWR);
>=20
>   =09pwrite(fd, "AAAAAAAA", 8, 0);=09/* the disk fails this block */
>   =09sync();
>   =09printf("%s:", path);
>   =09if (dsync_write)
>   =09=09printf(" RWF_DSYNC write at 16384: %s;",
>   =09=09       pwritev2(fd, &iov, 1, 16384, RWF_DSYNC) < 0 ?
>   =09=09       strerror(errno) : "ok");
>   =09printf(" fsync: %s\n", fsync(fd) < 0 ? strerror(errno) : "ok");
>   =09close(fd);
>   }
>=20
>   int main(void)
>   {
>   =09run("/tmp/bad-older-fsync", 0);
>   =09run("/tmp/bad-older-write", 1);
>   }
>=20
>  Documentation/filesystems/vfs.rst |  6 +++++
>  block/bdev.c                      |  1 +
>  drivers/dax/device.c              |  1 +
>  fs/aio.c                          |  3 ++-
>  fs/coda/file.c                    |  3 +++
>  fs/file_table.c                   |  2 ++
>  fs/nfs/file.c                     | 12 ++++++++-
>  fs/open.c                         |  1 +
>  fs/overlayfs/file.c               |  6 ++++-
>  fs/sync.c                         | 56 +++++++++++++++++++++++++++++++++=
+++---
>  include/linux/fs.h                |  7 ++++-
>  io_uring/sync.c                   |  2 +-
>  mm/msync.c                        |  2 +-
>  13 files changed, 93 insertions(+), 9 deletions(-)
>=20
> diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystem=
s/vfs.rst
> index 1824462..54f58a3 100644
> --- a/Documentation/filesystems/vfs.rst
> +++ b/Documentation/filesystems/vfs.rst
> @@ -720,6 +720,12 @@ request, subsequent requests on the same file descri=
ptor should return
>  0, unless further writeback errors have occurred since the previous file
>  synchronization.
> =20
> +A synchronous write (O_SYNC, O_DSYNC, RWF_SYNC, RWF_DSYNC, or any write =
on a
> +sync mount or file) may also report a writeback error, possibly one of a=
n
> +earlier write.  It is not a file sync request, so the next file sync req=
uest
> +should report the error again.
> +fsync on a stacked filesystem does not do so yet.
> +
>  Ideally, the kernel would report errors only on file descriptions on
>  which writes were done that subsequently failed to be written back.  The
>  generic pagecache infrastructure does not track the file descriptions
> diff --git a/block/bdev.c b/block/bdev.c
> index f20f91b..ab1fba7 100644
> --- a/block/bdev.c
> +++ b/block/bdev.c
> @@ -1033,6 +1033,7 @@ int bdev_open(struct block_device *bdev, blk_mode_t=
 mode, void *holder,
>  =09=09bdev_file->f_mode |=3D FMODE_WRITE_RESTRICTED;
>  =09bdev_file->f_mapping =3D bdev->bd_mapping;
>  =09bdev_file->f_wb_err =3D filemap_sample_wb_err(bdev_file->f_mapping);
> +=09bdev_file->f_fsync_err =3D bdev_file->f_wb_err;
>  =09bdev_file->private_data =3D holder;
> =20
>  =09return 0;
> diff --git a/drivers/dax/device.c b/drivers/dax/device.c
> index e52f488..978fad5 100644
> --- a/drivers/dax/device.c
> +++ b/drivers/dax/device.c
> @@ -343,6 +343,7 @@ static int dax_open(struct inode *inode, struct file =
*filp)
>  =09filp->f_mapping =3D inode->i_mapping;
>  =09filp->f_wb_err =3D filemap_sample_wb_err(filp->f_mapping);
>  =09filp->f_sb_err =3D file_sample_sb_err(filp);
> +=09filp->f_fsync_err =3D filp->f_wb_err;
>  =09filp->private_data =3D dev_dax;
>  =09inode->i_flags =3D S_DAX;
> =20
> diff --git a/fs/aio.c b/fs/aio.c
> index 8cf0287..e73896f 100644
> --- a/fs/aio.c
> +++ b/fs/aio.c
> @@ -1705,7 +1705,8 @@ static void aio_fsync_work(struct work_struct *work=
)
>  =09struct aio_kiocb *iocb =3D container_of(work, struct aio_kiocb, fsync=
.work);
> =20
>  =09scoped_with_creds(iocb->fsync.creds)
> -=09=09iocb->ki_res.res =3D vfs_fsync(iocb->fsync.file, iocb->fsync.datas=
ync);
> +=09=09iocb->ki_res.res =3D vfs_fsync_request(iocb->fsync.file, 0,
> +=09=09=09=09=09=09     LLONG_MAX, iocb->fsync.datasync);
> =20
>  =09put_cred(iocb->fsync.creds);
>  =09iocb_put(iocb);
> diff --git a/fs/coda/file.c b/fs/coda/file.c
> index c9fba41..786a081 100644
> --- a/fs/coda/file.c
> +++ b/fs/coda/file.c
> @@ -313,6 +313,9 @@ int coda_fsync(struct file *coda_file, loff_t start, =
loff_t end, int datasync)
>  =09host_file =3D cfi->cfi_container;
> =20
>  =09err =3D vfs_fsync(host_file, datasync);
> +=09/* msync() syncs host_file directly and must not repeat the error. */
> +=09if (err)
> +=09=09file_check_and_advance_fsync_err(host_file);
>  =09if (!err && !datasync)
>  =09=09err =3D venus_fsync(coda_inode->i_sb, coda_i2f(coda_inode));
>  =09inode_unlock(coda_inode);
> diff --git a/fs/file_table.c b/fs/file_table.c
> index 666104f..1e1841d 100644
> --- a/fs/file_table.c
> +++ b/fs/file_table.c
> @@ -220,6 +220,7 @@ static int init_file(struct file *f, int flags, const=
 struct cred *cred)
>  =09f->f_pos=09=3D 0;
>  =09f->f_wb_err=09=3D 0;
>  =09f->f_sb_err=09=3D 0;
> +=09f->f_fsync_err=09=3D 0;
> =20
>  =09/*
>  =09 * We're SLAB_TYPESAFE_BY_RCU so initialize f_ref last. While
> @@ -366,6 +367,7 @@ static void file_init_path(struct file *file, const s=
truct path *path,
>  =09file->f_mapping =3D path->dentry->d_inode->i_mapping;
>  =09file->f_wb_err =3D filemap_sample_wb_err(file->f_mapping);
>  =09file->f_sb_err =3D file_sample_sb_err(file);
> +=09file->f_fsync_err =3D file->f_wb_err;
>  =09if (fop->llseek)
>  =09=09file->f_mode |=3D FMODE_LSEEK;
>  =09if ((file->f_mode & FMODE_READ) &&
> diff --git a/fs/nfs/file.c b/fs/nfs/file.c
> index 38f830a..3004c12 100644
> --- a/fs/nfs/file.c
> +++ b/fs/nfs/file.c
> @@ -734,6 +734,13 @@ static const struct vm_operations_struct nfs_file_vm=
_ops =3D {
>  =09.page_mkwrite =3D nfs_vm_page_mkwrite,
>  };
> =20
> +/* fsync() does not repeat these errors after write() has reported them.=
 */
> +static void nfs_write_reported(struct file *file, int error)
> +{
> +=09if (error =3D=3D -EDQUOT || error =3D=3D -EFBIG || error =3D=3D -ENOS=
PC)
> +=09=09file_check_and_advance_fsync_err(file);
> +}
> +
>  ssize_t nfs_file_write(struct kiocb *iocb, struct iov_iter *from)
>  {
>  =09struct file *file =3D iocb->ki_filp;
> @@ -801,8 +808,10 @@ ssize_t nfs_file_write(struct kiocb *iocb, struct io=
v_iter *from)
>  =09=09=09=09=09iocb->ki_pos - 1);
>  =09}
>  =09result =3D generic_write_sync(iocb, written);
> -=09if (result < 0)
> +=09if (result < 0) {
> +=09=09nfs_write_reported(file, result);
>  =09=09return result;
> +=09}
> =20
>  out:
>  =09/* Return error values */
> @@ -815,6 +824,7 @@ out:
>  =09case -ENOSPC:
>  =09=09nfs_wb_all(inode);
>  =09=09error =3D file_check_and_advance_wb_err(file);
> +=09=09nfs_write_reported(file, error);
>  =09=09if (error < 0)
>  =09=09=09result =3D error;
>  =09}
> diff --git a/fs/open.c b/fs/open.c
> index bb484b0..c39aab6 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -947,6 +947,7 @@ static int do_dentry_open(struct file *f,
>  =09f->f_mapping =3D inode->i_mapping;
>  =09f->f_wb_err =3D filemap_sample_wb_err(f->f_mapping);
>  =09f->f_sb_err =3D file_sample_sb_err(f);
> +=09f->f_fsync_err =3D f->f_wb_err;
> =20
>  =09if (unlikely(f->f_flags & O_PATH)) {
>  =09=09f->f_mode =3D FMODE_PATH | FMODE_OPENED;
> diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
> index 7433220..4eb5f06 100644
> --- a/fs/overlayfs/file.c
> +++ b/fs/overlayfs/file.c
> @@ -462,7 +462,11 @@ static int ovl_fsync(struct file *file, loff_t start=
, loff_t end, int datasync)
>  =09=09return PTR_ERR(upperfile);
> =20
>  =09with_ovl_creds(file_inode(file)->i_sb)
> -=09=09return vfs_fsync_range(upperfile, start, end, datasync);
> +=09=09ret =3D vfs_fsync_range(upperfile, start, end, datasync);
> +=09/* msync() syncs upperfile directly and must not repeat the error. */
> +=09if (ret)
> +=09=09file_check_and_advance_fsync_err(upperfile);
> +=09return ret;
>  }
> =20
>  static int ovl_mmap(struct file *file, struct vm_area_struct *vma)
> diff --git a/fs/sync.c b/fs/sync.c
> index 4a84dd8..8931ac0 100644
> --- a/fs/sync.c
> +++ b/fs/sync.c
> @@ -201,6 +201,49 @@ int vfs_fsync(struct file *file, int datasync)
>  }
>  EXPORT_SYMBOL(vfs_fsync);
> =20
> +/**
> + * file_check_and_advance_fsync_err - get the error fsync still has to r=
eport
> + * @file:=09=09file to check
> + *
> + * A synchronous write reports writeback errors through @file too, and t=
he
> + * error may belong to an older write.  Find the error that was last rep=
orted
> + * through @file, and mark it as reported by a file sync request.
> + *
> + * Return: that error, or 0 if a file sync request has reported it befor=
e.
> + */
> +int file_check_and_advance_fsync_err(struct file *file)
> +{
> +=09int err;
> +
> +=09if (READ_ONCE(file->f_fsync_err) =3D=3D READ_ONCE(file->f_wb_err))
> +=09=09return 0;
> +
> +=09spin_lock(&file->f_lock);
> +=09err =3D errseq_check(&file->f_wb_err, file->f_fsync_err);
> +=09file->f_fsync_err =3D file->f_wb_err;
> +=09spin_unlock(&file->f_lock);
> +=09return err;
> +}
> +EXPORT_SYMBOL(file_check_and_advance_fsync_err);
> +
> +/**
> + * vfs_fsync_request - vfs_fsync_range() for a file sync request of user=
 space
> + * @file:=09=09file to sync
> + * @start:=09=09offset in bytes of the beginning of data range to sync
> + * @end:=09=09offset in bytes of the end of data range (inclusive)
> + * @datasync:=09=09perform only datasync
> + *
> + * Return: a writeback error that no file sync request has reported yet,=
 or the
> + * result of vfs_fsync_range().
> + */
> +int vfs_fsync_request(struct file *file, loff_t start, loff_t end, int d=
atasync)
> +{
> +=09int ret =3D vfs_fsync_range(file, start, end, datasync);
> +=09int err =3D file_check_and_advance_fsync_err(file);
> +
> +=09return err ? err : ret;
> +}
> +
>  static int do_fsync(unsigned int fd, int datasync)
>  {
>  =09CLASS(fd, f)(fd);
> @@ -208,7 +251,7 @@ static int do_fsync(unsigned int fd, int datasync)
>  =09if (fd_empty(f))
>  =09=09return -EBADF;
> =20
> -=09return vfs_fsync(fd_file(f), datasync);
> +=09return vfs_fsync_request(fd_file(f), 0, LLONG_MAX, datasync);
>  }
> =20
>  SYSCALL_DEFINE1(fsync, unsigned int, fd)
> @@ -274,7 +317,7 @@ int sync_file_range(struct file *file, loff_t offset,=
 loff_t nbytes,
>  =09if (flags & SYNC_FILE_RANGE_WAIT_BEFORE) {
>  =09=09ret =3D file_fdatawait_range(file, offset, endbyte);
>  =09=09if (ret < 0)
> -=09=09=09goto out;
> +=09=09=09goto report;
>  =09}
> =20
>  =09if (flags & SYNC_FILE_RANGE_WRITE) {
> @@ -285,12 +328,19 @@ int sync_file_range(struct file *file, loff_t offse=
t, loff_t nbytes,
>  =09=09else
>  =09=09=09ret =3D filemap_flush_range(mapping, offset, endbyte);
>  =09=09if (ret < 0)
> -=09=09=09goto out;
> +=09=09=09goto report;
>  =09}
> =20
>  =09if (flags & SYNC_FILE_RANGE_WAIT_AFTER)
>  =09=09ret =3D file_fdatawait_range(file, offset, endbyte);
> =20
> +report:
> +=09if (flags & (SYNC_FILE_RANGE_WAIT_BEFORE | SYNC_FILE_RANGE_WAIT_AFTER=
)) {
> +=09=09int err =3D file_check_and_advance_fsync_err(file);
> +
> +=09=09if (err)
> +=09=09=09ret =3D err;
> +=09}
>  out:
>  =09return ret;
>  }
> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 5b3a100..1b3d79d 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h
> @@ -1246,8 +1246,9 @@ static inline int ra_has_index(struct file_ra_state=
 *ra, pgoff_t index)
>   * @f_pipe: specific to pipes
>   * @f_pos: file position
>   * @f_security: LSM security context of this file
> - * @f_wb_err: writeback error
> + * @f_wb_err: writeback error last reported through this file
>   * @f_sb_err: per sb writeback errors
> + * @f_fsync_err: value of @f_wb_err last reported by a file sync request
>   * @f_ep: link of all epoll hooks for this file
>   * @f_task_work: task work entry point
>   * @f_llist: work queue entrypoint
> @@ -1284,6 +1285,7 @@ struct file {
>  =09/* --- cacheline 2 boundary (128 bytes) --- */
>  =09errseq_t=09=09=09f_wb_err;
>  =09errseq_t=09=09=09f_sb_err;
> +=09errseq_t=09=09=09f_fsync_err;
>  #ifdef CONFIG_EPOLL
>  =09struct hlist_head=09=09*f_ep;
>  #endif
> @@ -2677,6 +2679,9 @@ static inline int file_write_and_wait(struct file *=
file)
>  extern int vfs_fsync_range(struct file *file, loff_t start, loff_t end,
>  =09=09=09   int datasync);
>  extern int vfs_fsync(struct file *file, int datasync);
> +int file_check_and_advance_fsync_err(struct file *file);
> +int vfs_fsync_request(struct file *file, loff_t start, loff_t end,
> +=09=09      int datasync);
> =20
>  extern int sync_file_range(struct file *file, loff_t offset, loff_t nbyt=
es,
>  =09=09=09=09unsigned int flags);
> diff --git a/io_uring/sync.c b/io_uring/sync.c
> index ab7fa1c..dd8034e 100644
> --- a/io_uring/sync.c
> +++ b/io_uring/sync.c
> @@ -78,7 +78,7 @@ int io_fsync(struct io_kiocb *req, unsigned int issue_f=
lags)
>  =09/* fsync always requires a blocking context */
>  =09WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
> =20
> -=09ret =3D vfs_fsync_range(req->file, sync->off, end > 0 ? end : LLONG_M=
AX,
> +=09ret =3D vfs_fsync_request(req->file, sync->off, end > 0 ? end : LLONG=
_MAX,
>  =09=09=09=09sync->flags & IORING_FSYNC_DATASYNC);
>  =09io_req_set_res(req, ret, 0);
>  =09return IOU_COMPLETE;
> diff --git a/mm/msync.c b/mm/msync.c
> index 90b491a..775b18a 100644
> --- a/mm/msync.c
> +++ b/mm/msync.c
> @@ -93,7 +93,7 @@ SYSCALL_DEFINE3(msync, unsigned long, start, size_t, le=
n, int, flags)
>  =09=09=09=09(vma->vm_flags & VM_SHARED)) {
>  =09=09=09get_file(file);
>  =09=09=09mmap_read_unlock(mm);
> -=09=09=09error =3D vfs_fsync_range(file, fstart, fend, 1);
> +=09=09=09error =3D vfs_fsync_request(file, fstart, fend, 1);
>  =09=09=09fput(file);
>  =09=09=09if (error || start >=3D end)
>  =09=09=09=09goto out;

I don't think you want a separate errseq_t for this.

What we should do instead is just take a sample of the inode's errseq_t
before doing the synchronous write and then check for errors vs. that
sample after doing the writeback.

The main difficulty is that the vfs_fsync_range() call in
generic_write_sync needs a mechanism to tell the ->fsync() op not to
check_and_advance because you plan to do it yourself for that case.
--=20
Jeff Layton <jlayton@kernel.org>
