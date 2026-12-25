Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9059606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=j/4H51S2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=C9eKvRkV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9048D40644;
	Fri, 25 Dec 2026 16:23:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nhzZTpAVSEQo; Fri, 25 Dec 2026 16:23:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AA8F040647
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798215800;
	b=baHwfM7M7doSWM8mk4eKov65FMSJxTmYUQSm6c0rLVyVCyOCOZwjNRhnvNH6kqj+I4CO
	 6vSeiUs5YJy70PbMIUdESURdfCcSqRmFgVVx4E6byc3m1MTozbwiNVYtuR4e4bGBda6b6
	 EJRKNWzjJ42wG5by05z3DToC0VyQH60CtPirr2IHpo4tvOjvfUdf0y4oIKPFQqb1qdv3w
	 iCqP4WT83nXba9d6VjqkZ/fPGh5xgLF40dLl136c3STJXzdJRkkRNImmhrzV+0OcdW4i4
	 NvLN/tUud4gpT/gYMCq/KDHEzU4Hx6sMoq/a3sn/I6xtySbJuRz0JpjwLq22trpXKCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798215800;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=yI7TF4MVi21APLlFBXVB/YMo70t8flx4TKZZigTObHY=;
	b=UTOsV/ah6ORGYhF++SfWjG/skBrNjuGcl7LT2A0fg3M4WUP+uo9uQ8NVfGhw2e5U1083
	 HReD/WcW1eATf3oLSSa5yYH8W3ownm4KxE7w+O00Pvjor1tTg3xmOOVwZXhM5UQc1dYa1
	 79ubDO6lttdTWg2yQAjpJ/QnMK9DPUQJXILTEiF06DMbJUTUTvOSz+oFmVjZ9y6kluBC+
	 /livDiwIMRA/UQ/vt9h/4zA9jEfRmPlLL8jvfz65rMN/EQUyaYTuSGdPaSXAEW14QZbpA
	 3G5Fupf65nrjgiWXyrHFDdCB0AApnbM8CyxEitqscTChSnZzQZwVs04XY4SpDgLDclg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=C9eKvRkV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798215800;
	bh=yI7TF4MVi21APLlFBXVB/YMo70t8flx4TKZZigTObHY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j/4H51S2wgkgplF3ENgED/o1l0KjSnAggWfjHV1yxd1sj72nQbgo1XTipUywoKHau
	 qyWnWpK2CoAiJcr+kezcVbM633yhAMzAi6m/ifT8jqXD02c/YKf6dmYk4iEDKVFJ8j
	 2sDfpbNv5ZQ0utiVUtdPtXFow7IPpm78cmN7pubNg63qBfxpFEshtr1oWNwRX+UkGI
	 X3mD+Vk9+Apjv9qfrCnwOOgMHWYzePCWSNm2YZEK5fK5txO9BK2qs2Y5TODY0Pn9IN
	 1kX7QYy1Ydz8sRLa9emyOPLmAN9hsaUMnnPMS2Ymh1pSFfDVUTE5hKLxRAsK/8N78s
	 4rjvKfHZxztDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA8F040647;
	Fri, 25 Dec 2026 16:23:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0415B22B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:23:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DE5C940647
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n_aWtL7NWNnO for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:23:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5B95D40644
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=C9eKvRkV
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5B95D40644
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:23:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h84WxrlzSLOpzh84WxrKRY; Fri, 25 Dec 2026 17:23:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798215792; bh=0U5VOUB1ExCDFK3N0pyglzWa4qMloQvbReyx6DD/Md8=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=C9eKvRkVJepzLhHA4nFhVa1aApFiR7YQ8XF74uds9ScVlerEBhZ7x4o5yr60VDJYW
 Vl0cxc0ck6aZb2QpRct6LKhF0DWXaKLnb2are3JhYa6qPrGFeG/mYk/FRvYnbvsZkf
 +eYleKLqxzmMZ6LyKBnUya3NqQTqWvbEA0mWavMV8h4T8RffvBdgrgyAltRDtiwkbr
 q0IhPpwNzp8VxpJuXLc1R+sgsotGWvkxd8Bdz+Wb/vAnmwqGvOag2PBifQ/DtZjmwb
 tDRvhU+gPg6z5ehaVtc4j6Ee6RAvSboBCRYWq7Qlc1xb8fUK85bQDRO2RYXYaroCK9
 L1Bx9db5d/AcA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>
In-Reply-To: <ay5-X9CTXqlQ6kYZ@windsurf>
References: <1873076800b223660b967fecf288a0702349b67d.1798208409.git.giulio.benetti@benettiengineering.com>
 <ay5-X9CTXqlQ6kYZ@windsurf>
Date: Fri, 25 Dec 2026 17:23:12 +0100
Message-ID: <179821579237.2548516.8933575835505224164.br-5213@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDbI+ncxdHeD6A6iRF+zqwlkilrEIFmnXfyWm0XSLojJCu3HvJcvtYVb+efvVTXoz0EsJAc/UMX1OvmNNfdhUKvsWYKYn578zuEcXhwNdZdEwnhDk+E4
 6N5NzOP+p8zK2VSH489gcT/USaLSj+p0az6TYg4WVeCkRwq/Rz5E5ESfRPwwOJIQfJNtuVvKAQ1LOPa8dBvKO1LQ8UvFUoyofeh4qGzH6frth+kAeVigG832
 9QlwrEjAiOyJ7ske4RGfpXnw9EEpUSQHW7r+XV5Kw/g39yF9lMsh/VVoKGW5iKo2eJYSEeE0R43F1jlg6u+4qg==
Subject: Re: [Buildroot] [PATCH]
 toolchain/toolchain-external/toolchain-external-bootlin: remove gdb
 dependencies from staging
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> I would rather fix the root of the problem and rebuild the toolchains.

Agreed, please drop my staging cleanup. gdbserver doesn't use readline.
We only need --with-system-readline to stop the top-level configure
from building the bundled copy.

I removed the readline dependency for gdbserver alone and built GDB
15.2, 16.3 and 17.1 for AArch64 with GCC 15.2. All three builds installed
gdbserver in debug-root and left readline and ncurses out of the sysroot.

Could you rebuild the affected 2026.08-1 toolchains with this change
under a new revision? I can then update the toolchain versions and
hashes on master and 2026.11.x.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
