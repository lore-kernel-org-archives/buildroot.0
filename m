Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E744606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 13:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ATUpYYMb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EA61280A92;
	Fri, 25 Dec 2026 13:41:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xTFfp8sh4nhU; Fri, 25 Dec 2026 13:41:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 181D180CB1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798206063;
	b=FBDeF7PzB2Cz+EoWH+rceDS8ckYbPWsqwcwN1K9KIIQjoWyT0QIexOGK4iAIHdMjNlua
	 s3ti3AG+QNEf+mvMApI3muDqtrmGugSnnjnpU9YsIVVLMRMCoeYUxsb0rJSFTuLSCbooX
	 AtUCGaRYBgEQ9ws6KWfVmvPtFdOWZskQY4TdpV0wF1Muz2X74UHocfPZQHy3xAAt4TtP9
	 XVB+B5t1H0OKrLi2eI+1Cpl/lK1E70IM1iXlTf8D5QHCXjE5F2vdxOKJ+tUb/VeYG5L7g
	 G22d0+dYGVD392gp0ELVx8vM2WdeHTtTDcmPbzUeA6yRwKmHfEklxOumzd5WHh744Uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798206063;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5MAE75wTc9fWklFK3whDEhNMWf9oChcAVuTYqqHNaxg=;
	b=NAmugAvWFg7N+i3YKTyd93o4EKEseBCCUXW+6Sxu2S9J51K+wEMDpfTnFz184zKQPTea
	 sDlX1IwhC6vufEnWE+eg0i1H9mz9/TiteE5cBHAXU7tLjG440vY29e0syf+eMqoRAd198
	 /LxiWfljdaDFztbiEoFhOC+q9YrxvBDNxoGnCtOqdQCBdKm6eslk1wSDtGlj9KzatlfK+
	 rQW6LjWJDrSbK6FkOCo1ExhxRC67y1RDrtB7JiYtQ14I4/hvUZITI9jABfi1w4MSSmnwu
	 Nsb5z9AGF3F6CUT7SZh7WyqJ++sAQK3irOG/61TsQF52AnG/+pcaFo8t9Cy0Kukey5w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798206063;
	bh=5MAE75wTc9fWklFK3whDEhNMWf9oChcAVuTYqqHNaxg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ATUpYYMbUGgxD3BCHqeMj8INNk67Rv9T2ARfUebcTJyb3/8clNHYLszi5K7tpn/Lo
	 1lXM8XxVGoKDBxYpEknhOFk8VK62gpIup5HqsLH4FeHy5d4mfqHYRQcsF57JjTIM02
	 okJmOG8OBfQF1PwuxVzWuZ5w09bRa72Cw504cZIMCEVA2G/izdBOz5Ae1+45vWKLW7
	 J9z+7iUbgbVpI0APw4HVGrT+/gmAwhzcaZhRC/8JSIL3811fyXpoloqu+U8fZSt6Hd
	 aM1jwaoWQClvgJIDZ9lqkXjUufDNdXHL7fVGOs6mGnD+8B+2mSBhIngI6+e5oi0SO8
	 MkK/Q+lMTPCcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 181D180CB1;
	Fri, 25 Dec 2026 13:41:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D397A22B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:41:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C57B16063A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:41:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0zRW8Kr8gK8E for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 13:41:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D37DE60631
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D37DE60631
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:40:58 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D38E01A1C08
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:40:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9A8FD602EC;
 Fri, 25 Dec 2026 13:40:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 683211155006C; Fri, 25 Dec 2026 14:40:55 +0100 (CET)
Date: Fri, 25 Dec 2026 14:40:54 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Message-ID: <ay5yYc3UBOBkFp-7@windsurf>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
 <79b051bb5d8cf3114367776a67cd359054a0c65c.1798024579.git.giulio.benetti@benettiengineering.com>
 <ay03DW8HBDM4FuJE@windsurf>
 <179819686951.2501686.6407234175372899841@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179819686951.2501686.6407234175372899841@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/libkcapi: fix build with GCC 14
 and an older host GCC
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 12:07:49PM +0100, Giulio Benetti wrote:
> libkcapi bundles an old AX_PROG_CC_FOR_BUILD macro that reuses the C
> standard option cached for the target compiler. Since autoconf 2.73, a
> GCC 14 target compiler gets -std=gnu23. The option is then passed to the
> host compiler too, and GCC 13 or older does not know it:
> 
>   gcc: error: unrecognized command-line option '-std=gnu23'
> 
> GCC 15 or newer defaults to C23, so no option is cached and the build
> works.
> 
> Update the macro from autoconf-archive.
> 
> Fixes:
> https://autobuild.buildroot.org/results/623dd25e889971e6c3fedf36866ff1bc2fda7914
> 
> Fixes: a6e8c07a330a ("package/autoconf: bump version to 2.73")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
