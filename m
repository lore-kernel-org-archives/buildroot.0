Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C4F606A6A1
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 21:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OrfCFio2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A4054051A;
	Thu, 24 Dec 2026 21:09:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id du0YDR9gjNjM; Thu, 24 Dec 2026 21:09:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0DAA540526
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798146571;
	b=QUXHO5DpSpExdVjCu8m0Re/XE/SLe7xFpby/QXgAaQZ/11PzvMMnBWHGA9n32HeksRk4
	 eAkRvxsIX6QqKZr5Jga4qzuT0e8cD6WFcdjoEXv+gZ9z4okU0vMnTq/XySvKS/0CgHYVi
	 6EwaEIaaSdu96gsEkPUQtOLlP9rg0C1hwj2JFk5VeUXixb9r6wBwqLKBygvSW/6qJWNdl
	 LpNjlMcd0T09v3n4s3ej+Dq2/tPjRR/lZV4YV5uWPu0fu1PPkoSKaZ/d0173KMkWK2quh
	 fmie8ZGFCDf7X7vYYyG5xnabbTPnK867G48KE6hzZPF8f5KsevKctS1lfdf8yEruedg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798146571;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=IGNDA+JkOXpb5RAD5/E3429cAQvwTdegjVZi9YRZmTc=;
	b=K/GNdVQpsZ2BcI0IhFPaZUOBT2yM7NSQv/yrFYq4ytTb4qZY6sK+5+4j/bwZ4za2ikBf
	 7Oo7pd+IOC8UN9KDzatN/d2BT85vbSj7vK1AdL3qE3aebrqAxXgS8vCyLKzNprwqs/4kJ
	 khn8Fzz3SjRC1rRK0UcvU2091IZTYs9GyzvK3OLSueEaYQJIIO4mnULuv8WczmkIjoz6U
	 U//FZ72Pj4TeXMRPttbKikp0FyeeE47vMKs2KzOTdfDpfMaOs8FmikILOwYgpVdGAkVXW
	 A71Av1XfAWcDN9SJaAuJ3Jd5GRUYHrSnWZrGgQlceioHnOoLzRpVCT+DCB3+7Hyq0WA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798146571;
	bh=IGNDA+JkOXpb5RAD5/E3429cAQvwTdegjVZi9YRZmTc=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OrfCFio2SD5xxZBMG8xbkaiKhYmTGTNM9UpB5C4q/uV1RSj3JQzO7Tu5gxNELiVlN
	 RY2JOPe1haIWmuPUMhvnhobNIgMKRzM0sWBRLoC0hf2ztiySJbWoCJWbufrKkSYQiE
	 rQpN9mqUeGcDpcHwww0Y92Lx01MkOFUWUltcO4YdwWzv3jwLcbe1v6mlRFcYLDF/4C
	 wAj/rr8G/sf2gd+7+aBBnGnKKH/EG9KsjIvV9zAOHQG3hRngUhsXeu/BMAOBOBUWgN
	 A6pJSXiJd9XPuJXGVGY+F+UNMw/beNBE/qbxhquKFckYqWyBVXtOIMV+txOgTqJ/Gg
	 1vFlLEttNewrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DAA540526;
	Thu, 24 Dec 2026 21:09:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 700A875
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 21:09:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6188440526
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 21:09:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VteZclezga-Q for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 21:09:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0445E4051A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.1;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0445E4051A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 21:09:27 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id A3B88B00539;
 Thu, 24 Dec 2026 22:09:24 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 24 Dec 2026 22:09:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 22:09:24 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
In-Reply-To: <de8c12ebb4e3a345cffb6b6e21b163a7ab2bb385.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
 <de8c12ebb4e3a345cffb6b6e21b163a7ab2bb385.1797096534.git.giulio.benetti@benettiengineering.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <0b01ee0f348a1b9a75870c80c5b5b729@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 12/12] support/testing: add zlib-ng runtime
 test
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

Thanks for the patch.

On 12/12/2026 19:50, Giulio Benetti wrote:
> Use zlib-ng as zlib provider, and pigz as zlib user: check that
> libz.so is zlib-ng, compress and decompress in gzip and zlib formats,
> check interoperability with the BusyBox gzip and gunzip applets, and
> that corrupted data is detected.
> 
> The test runs on an ARM926EJ-S, that has no FPU, so it also checks
> that zlib-ng doesn't use VFP instructions.
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
>  DEVELOPERS                                    |  1 +
>  support/testing/tests/package/test_zlib_ng.py | 53 +++++++++++++++++++
>  2 files changed, 54 insertions(+)
>  create mode 100644 support/testing/tests/package/test_zlib_ng.py
> 
[...]
> diff --git a/support/testing/tests/package/test_zlib_ng.py 
> b/support/testing/tests/package/test_zlib_ng.py
> new file mode 100644
> index 0000000000..607aad2480
> --- /dev/null
> +++ b/support/testing/tests/package/test_zlib_ng.py
> @@ -0,0 +1,53 @@
> +import os
> +
> +import infra.basetest
> +
> +
> +class TestZlibNg(infra.basetest.BRTest):

Do you think this test could be rewritten using the
common test_compressor_base class? See:
https://gitlab.com/buildroot.org/buildroot/-/blob/2026.11/support/testing/tests/package/test_compressor_base.py

See also the existing pigz test:
https://gitlab.com/buildroot.org/buildroot/-/blob/2026.11/support/testing/tests/package/test_pigz.py

> +    # zlib-ng is built with the zlib compatible API, so it provides
> +    # libz.so for the programs using zlib, like pigz.
> +    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
> +        """
> +        BR2_PACKAGE_ZLIB=y
> +        BR2_PACKAGE_ZLIB_NG=y
> +        BR2_PACKAGE_PIGZ=y
> +        BR2_TARGET_ROOTFS_CPIO=y
> +        # BR2_TARGET_ROOTFS_TAR is not set
> +        """
> +
> +    def test_run(self):
> +        cpio_file = os.path.join(self.builddir, "images", 
> "rootfs.cpio")
> +        self.emulator.boot(arch="armv5",
> +                           kernel="builtin",
> +                           options=["-initrd", cpio_file])
> +        self.emulator.login()
> +
> +        # The zlib library is the one from zlib-ng.
> +        self.assertRunOk("grep -q zlib-ng /usr/lib/libz.so.1")
> +
> +        data = "/tmp/data.txt"
> +        self.assertRunOk(f"seq 1 20000 > {data}")
> +        self.assertRunOk(f"md5sum {data} > /tmp/data.md5")
> +
> +        # Round trip in gzip format, also decompressing with BusyBox
> +        # gunzip, which has its own inflate implementation.
> +        self.assertRunOk(f"pigz -9 -k {data}")
> +        self.assertRunOk(f"pigz -t {data}.gz")
> +        self.assertRunOk(f"gunzip -c {data}.gz | md5sum | cut -d' ' 
> -f1 > /tmp/a.md5")
> +        self.assertRunOk("[ \"$(cat /tmp/a.md5)\" = \"$(cut -d' ' -f1 
> /tmp/data.md5)\" ]")
> +
> +        # And the other way round: compress with BusyBox gzip,
> +        # decompress with pigz.
> +        self.assertRunOk(f"gzip -c {data} > /tmp/bb.gz")
> +        self.assertRunOk("pigz -dc /tmp/bb.gz | md5sum | cut -d' ' -f1 
> > /tmp/b.md5")
> +        self.assertRunOk("[ \"$(cat /tmp/b.md5)\" = \"$(cut -d' ' -f1 
> /tmp/data.md5)\" ]")
> +
> +        # Round trip in zlib format.
> +        self.assertRunOk(f"pigz -z -c {data} > /tmp/data.zz")
> +        self.assertRunOk("pigz -dz -c /tmp/data.zz | md5sum | cut -d' 
> ' -f1 > /tmp/z.md5")
> +        self.assertRunOk("[ \"$(cat /tmp/z.md5)\" = \"$(cut -d' ' -f1 
> /tmp/data.md5)\" ]")
> +
> +        # Corrupted data must be detected.
> +        self.assertRunOk(f"cp {data}.gz /tmp/bad.gz")
> +        self.assertRunOk("printf 'XXXX' | dd of=/tmp/bad.gz bs=1 
> seek=100 conv=notrunc")
> +        self.assertRunNotOk("pigz -t /tmp/bad.gz")
> --
> 2.47.3

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
