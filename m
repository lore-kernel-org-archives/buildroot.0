Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33808606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LBM89men;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aeKDK+Fd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A80580AA0;
	Wed, 23 Dec 2026 22:57:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BtY1n8F8-j_J; Wed, 23 Dec 2026 22:57:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2535780B88
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066646;
	b=TFu9whrfqW1IUAfamx2GHDLTuTpLKOCpe5a4Y2UU/QHPSfJhLFza0emf3aLTmN8VY/a4
	 R9Nd5GeoTCwiPDrHoxgSm9oeHG8zoDw/hyHkVw7re4Po298fnEI4b5UXz7m88fQh/9uo1
	 lmq/IPZezVbk2VgY8z4ihIeJF77IUXDQ4ghI9F5ZnxG+eLLL89su8MCx08BsauNU6tFtW
	 odBMQxflnKER6/V1AbDkfnGZE09DximIOPcLfP9oc4jlNvhWGG0Ogju7p7eSQ1pvZegUh
	 fU8LmszHxj2i0vMfbMG+4mSDVera1bTQQgOBE+p4QmR5DEN8Kfwl3pISZXCldg5dWug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066646;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=3fCC3cB3JLvpCKdgjrbGoS9uUcJUqOaDwJWeza0jUn8=;
	b=A5Rn+6rZW63jqSLPRnNp2r1zPPm2+FZZ66acwiA+wxb6EPCSi/VSBQEFN1NsPA49FBK8
	 UxAuWkHjDV2AKKxcIrSuM0T3lkAYm/BJAtCZ85zFE/4t0piznopNZOqPTQL4Xban1zXyO
	 N6kQOnzaniw6m1e8eN/3QgvH8BjS+tH4garF0e3AKAz4Oo43iorwKswhazS3noFusSqTj
	 mUepMhLG0nWYXE9VTwQIq66Mj0vSX6ADxWWLg2PiMJPDwVn9Kp/Ingsjaswj7LWwJwOGL
	 AaT9mXnWdMQ2zmc75+XYC7xPmWqQXGm6tsh4u9QPDnrFnZr7THoV7LaUFVAoZ4TFHSQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066646;
	bh=3fCC3cB3JLvpCKdgjrbGoS9uUcJUqOaDwJWeza0jUn8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LBM89menrk/wIDI+j+5PtsPThFH4/wat8Mk6ca6oJkIJmDGkuyVURumEnQAZz1WwH
	 ifPNB1KPBJGSNmS1mSPDkVPB8U+tepobBYlm0Zya4NJl6BYA4XCuZ9t65N95laTxzf
	 /Rz3KdkjJLZXNh7jhfi/VfDU1r3CV/LKP6+HMLkorXfwgBaElvdyKS5g7V6ZXKo/Hu
	 gN5Cs6Fo9L2lVQjOeynpN54DxpQ6Am4ka5mRFGlJ61DzjHafm5ZfSiFPCgm5XVvWpD
	 5kTjiqxzfcK+9UCuu814K+GR4E74527WzZbbPEd343/mNdGPBVH7IwJaJilj6f7zTL
	 XpAgt+iim2QDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2535780B88;
	Wed, 23 Dec 2026 22:57:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8962E3F9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6D10540BAB
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RUVZNvcK_HCB for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 71A7140B6F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=aeKDK+Fd
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 71A7140B6F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:19 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVGnxShTqFSE1gVGnxPwTz; Wed, 23 Dec 2026 23:57:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066637; bh=y1Ec0s1QOC++EbZajlmxWhHtQ3QM7Kou+cE4XO2NPLY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=aeKDK+FdBrMnEGQ+4Pc2qKVBuBGu3H4UYu9hI19DP5QlETItVp1fw70vpyCJHw67V
 GDlZIweruVyOGzEaqVeyToB2SVee/I/Dmk6t5OHBlIRbK1L6/UiaViDV89onrbXpeB
 /Fuk4dv+YNFOZLOPRBfMVdG/AoMGVmnZyQlnNnSZCZPyAmJQrxIDh+5SU8g2ZcR3LY
 QuHo+doSMhz1oiyidybaRNzxZ3VPzpowxwDH5NvuDD5Vs1A8HjJbq6fS8ZMeI3NrSQ
 cTCpSAAyKfX7Ztb2CODh53x+Jk+SSVnFRFmwNc+P36A+ASu/Y7hvyH8Osq/ayGi65k
 SXRHaHH5da19A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <552592df3604c5fc2d601f4d1a837db562193bb6.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <552592df3604c5fc2d601f4d1a837db562193bb6.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806663767.962175.9466225794001497923@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:57:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNUL00jgOcxcCetOxnjBV8Ug7bN/HMbfb1hOS7yP/4Bc1CiHJSWTrmHv/ot2X9r1t203OuR1p5UMfwnmdwlKDHTzv1Pkv+lzTrens+MJQjFJcEYLbyDf
 uybgbOOqMgU3Ab7Bo/JQb/UYukrDskXQWLEBC5G+AmtLoSpbC5hOu4D0F8Bh60xaxUf+sPiQ8LSXVxr3uv/5s3QlhRZB+vtV9mzwHT0PuEQnUudTWyx3MH1d
 sclK/+SA49dWbsmOXdkrZr15Ycy34JiEMojhhA+0pXc=
Subject: Re: [Buildroot] [PATCH 14/29 v2] package/riscv-isa-sim: afirm
 host-boost dependency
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann,

> +	select BR2_PACKAGE_HOST_BOOST

I selected host-riscv-isa-sim on its own. The host Boost symbol appeared
in .config and the later options in the series resulted in
--with-libraries=regex,system. Please fix the spelling of 'afirm' in the
subject.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
