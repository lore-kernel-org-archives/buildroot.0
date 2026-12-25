Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BDD606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cXUc85v5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AE8574062A;
	Fri, 25 Dec 2026 14:44:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G0qjugoQ40Jz; Fri, 25 Dec 2026 14:44:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CFDA540642
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209879;
	b=qLpEt5hFC7qF0/pbfbQakGQikYTfHnjJYf0Y7E6u86ITWhpgAr657LGvQtX7m99/reE+
	 /5dHX2MZ7K749A84lzlgN8yCmq254VCVhdfEeRObe6pfnT+B2Wyuigz2DsPQplzwNEnW7
	 +6nXTJgyS70VmFK9UX18UKpy+eADuVinVUr7e5v+cGnGPl8M9SNrjNftllLY8SzNqxp4L
	 EmnNgCA8Jy8SCRyTCxhGcVfsvAz3NPIxPWX4xuDtO5C/rUBrfz/EUAlO1qfkSaqKqxLiI
	 52432UglLw513P5Ev9zrZXqXsEb4eNij7wvFin11Ls0Nl0TJW96uJmCUIC669cEADwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209879;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=k6iVGsM1TMtRtD2iQzw6t8rYlVlot8QbviUvh8L5P2w=;
	b=m09MqslN9MaGn4B3ZH3KqnyR6kDpMrBAG5bIx9Dm+uJcFgV/oKBIHyOZJYCD0eNZOZkV
	 9GeDPU9s09Pp+G4cpWFG2IPD67P1ctebiuoXDBKFVnWG2olrj6vDLagp8RFDv4NmrxN6g
	 W3yJkNZCIGdQUqtgIoDVr0pO1AYLNrJ8xM0PCqvhHq8brrPbrRlwo0+e5ku0r3U8nwMME
	 CkX86Aw5IyvGlM07lhgNDqCt5nw501j/39Ksb/fsFDfmcZejwWXtRBcgvwHn0AFRcdUZE
	 mNCzYEjJYmDZRebQ8iE7sloTayyPj6wFL8Wkk/mp1yEzNmBVJFTJOhyQmropy4zyzuw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798209879;
	bh=k6iVGsM1TMtRtD2iQzw6t8rYlVlot8QbviUvh8L5P2w=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cXUc85v5xIT3fSqbDmYGd/MvHP4G4OR7vqcUHnMdZJOF4Tne7bXjn8Ja9uPvthlJO
	 fu56sh6aiyd6c9CjIe/Y/AVIn/9GnvTdXFlQGCSgsF4fc+sPkYO1uA/rGgxr5K6rwk
	 sEh2yRukyLBdpEvytyNPd41zWM+jEYmLFvRjarQvl31srD4uptttvrnlipe3NT7csj
	 0CuehSfj9cp6XcYLnsZBLSvuVDgJQx8OVjd/TbAHAm0TTv2WgpH7Dcz/EYsgYBWREJ
	 5QaZ5xNCKDuTOzyVQJCHC4LGlBVmQkoofWzOrSLJdaGTRaUUlqgaAr35jPE1FTbyxe
	 esRqufXklo8Zw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CFDA540642;
	Fri, 25 Dec 2026 14:44:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B50D16C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:44:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9AF1E80E27
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:44:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x4t9zSJmdjSf for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:44:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BAB1080E1D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BAB1080E1D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:44:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id AE0274E41AB8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:44:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6D049602EC;
 Fri, 25 Dec 2026 14:44:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8E47D11550051; Fri, 25 Dec 2026 15:44:34 +0100 (CET)
Date: Fri, 25 Dec 2026 15:44:33 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay6BIwr3LUmtEnx_@windsurf>
References: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
 <905d25a8b8205030f9cc6d54dba87011d2ff5728.1797161636.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <905d25a8b8205030f9cc6d54dba87011d2ff5728.1797161636.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/4] support/testing: add mongoose runtime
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
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	NUMERIC_HTTP_ADDR,SPF_HELO_PASS,SPF_PASS,WEIRD_PORT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 03:10:45PM +0100, Giulio Benetti wrote:
> +class TestMongoose(infra.basetest.BRTest):
> +    # Mongoose is a static library: it is tested through a small HTTP
> +    # server using it.
> +    br2_external = [infra.filepath("tests/package/br2-external/mongoose")]
> +    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
> +        """
> +        BR2_PACKAGE_MONGOOSE=y
> +        BR2_PACKAGE_MONGOOSE_TEST=y
> +        BR2_TARGET_ROOTFS_CPIO=y
> +        # BR2_TARGET_ROOTFS_TAR is not set
> +        """
> +
> +    def test_run(self):
> +        cpio_file = os.path.join(self.builddir, "images", "rootfs.cpio")
> +        self.emulator.boot(arch="armv5",
> +                           kernel="builtin",
> +                           options=["-initrd", cpio_file])
> +        self.emulator.login()
> +
> +        url = "http://127.0.0.1:8000"
> +        self.assertRunOk("mkdir -p /tmp/www")
> +        self.assertRunOk("echo 'Hello from Mongoose' > /tmp/www/index.html")
> +        self.assertRunOk(f"mongoose-test {url} /tmp/www &")
> +        self.assertRunOk(f"for i in $(seq 30); do wget -q -O /dev/null {url}/ "
> +                         "&& break; sleep 1; done")

My brain needed a few cycles to understand that this loop was there
just to wait for the server to be up and running. So I've added a
small comment above this line.

Applied with this change. Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
