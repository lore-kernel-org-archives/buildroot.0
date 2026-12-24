Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D061C606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ajPASvgf;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EvRiGZyb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D52A40C0C;
	Thu, 24 Dec 2026 07:41:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sLkSnSOqiFaD; Thu, 24 Dec 2026 07:41:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9BF4040C2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098108;
	b=qD4Bd7goqNG+hYFRlz2631YmYLA0ixQDaRwzR7P/5heMLxbYYARkeZHV8Hh68P4osHRx
	 aZrl4qt667aEfm38zuaUic1nuETvJmwyLFZoc4CwYfBEvsC9VOns1VZINqCEXk9PhJ5Lh
	 k5HKbBqRavi73t3mjhvmOYmoIm2tUAKu7zZQ9Nuajy4fRfS3hlAPRAwaC376S3C6vbUbs
	 Y4IJ2xoxWvzD5bIdTsTCvpmwyT7IYRbnlwiYQhmrJHqP9qOXdfnGzVkorFsdaAQy0/80a
	 8aMX5HuXh8qFmhPFT7cAN7OK4+tgnA13T/gNg5nwCMJdYcaypmO4U5GPhMRG8jTAFyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098108;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=l2TPswPwEaUuNiTeBWKEGU0bbhgF459w6BguGqDn7ms=;
	b=DtrF8ut+6Cza9ua4IUtTl+TMqF2B5F907V3bTSTfRrm9CpT5GJm4MsppGQh1qz+mHZhA
	 l3BDza/84DyCKLUOsGfRTeeLKTwCSF1GE5RSW2gmZXXM1IesVtGNEHPeuMV3Ey/eXAe6q
	 WVIlOqRZgnOXIrIxOvViLeqbK498UnSWLWUDWnS5BBv8IS/8k+B9nP3CyCHcFwPV1FD/7
	 qFHqPAMoeMMpjqnKzbnrmWg2/S4KhHdO+FqVj6zHR8u7gQYYHtay5Cu9b1guZeHE994b2
	 s9WpfA4mdpIuyjIO2zzxa9lXuwa+K5ejmG96RiAI2YAVNAX2qh+ypC2k4LYawTYW6aA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098108;
	bh=l2TPswPwEaUuNiTeBWKEGU0bbhgF459w6BguGqDn7ms=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ajPASvgfmV8/ggwrKOmc73oXgC3Ij0OXFMOk1/UhREt8cIDImqf2FIIxzLxVestrT
	 MsBZSLxBJ1p4Z3DnCecxmK77kpizV1VG9e1BQvCApx90TV7aZ/965g/vINb5RliVPo
	 I+O15uJL14bXykhlCgwibGUhOSQxwBY2oiWsxpDNSIHbZT0btKNtfcNLwnqBQnWyfl
	 9MnyV+IUb2KtxR1vO+Vh30vk4ogYoqTFvUqedjewTfO7aInlEB0FALwNytaBEJ7ncB
	 uGfee4OQ1FHxjv/++RqLLzt4heSbtQ8sMPEiIbPLWcKnQ5mJ9Kj9QXlheGL2TepbMS
	 c1f2CXgkju0KQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9BF4040C2C;
	Thu, 24 Dec 2026 07:41:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 03CF1D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DD837809BD
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a-gybckRfw5h for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:41:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6438F8096A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=EvRiGZyb
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6438F8096A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:44 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdSHxFNVt6VShgdSIxmTKK; Thu, 24 Dec 2026 08:41:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098102; bh=isFucjvbT5SM9HBDvPvU6Hom2KYkpNU5rnJVHj0hikg=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=EvRiGZybNddGftugD4qaQ8KeOVIPMYJXHVXPe3gZigQLccHffPb68sp1GoAKWz9uQ
 x3p+oM+kHGlk5MZMAOIBE/eujSjPrVvnc4RkVa1aCIxcaRlNP+EhoE6fCqq/nGqq8v
 oCDSX8qLVuGnDlIH+GMCLD6gGY8N+mGG9kKouBgnxRFBiRn9jtNFOR7Fn903/4e9Ab
 UsFtJlmWacE8Ahq1YOwKsMOVjKzXND7BWyF4UiqtmZAIT3MY9lWgNatcFhoUx1L8fs
 q0/k26S6HsxA/FZES1Krke4khgU0bu09K0o8v8YHWqt5mcfd41a0I1M83lEJHVFUP5
 u5rw6mBJWHpwg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Ricardo Martincoski <ricardo.martincoski@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20230903163509.614740-2-ricardo.martincoski@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20230903163509.614740-2-ricardo.martincoski@gmail.com>
Message-ID: <179809810251.598798.4825291073890844397@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:41:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKsG/i3/i2iu5oC1AHpNdER1tebBwJMV+A2XhsVwAjg5BtxzsfMEKcp8WDDDKKDOtaB0bQ1Q/XVDP5EDLVA4qT1TO0+FXSSs/+36UJSZWQEJjTqPWyZz
 6or+1Ph5uouyGOu6Gz9p4s+C624sx3CVVJ4GB2dV2ufwhsoWnTCfx17GPiUkjZRfssTxU58r1GSzEF89OTy4SnI57mmJqz69F5wKiaYlnQgAt7OzWRGcL2Q/
 3TvOjoSsmbcyaoTp/g1JejCWh14FmChvPOljhkitg0cfxPl29mhjveR4FFRSmdlY
Subject: Re: [Buildroot] [next v3 1/3] utils/check-package: factor-out
 check_disabled()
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ricardo,

> +    def check_disabled(self, line_before):
> +        if self.disable.search(line_before):
> +            return True
> +        return False

I kept the current missing-file handling when rebasing the caller and
ran the complete checkpackagelib suite with the three patches applied.
All 373 tests passed. The plain check-package directive still suppressed
the next line in my separate check.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
