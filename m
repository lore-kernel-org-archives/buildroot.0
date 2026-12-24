Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47A6606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GxLHRVFZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8618240B05;
	Thu, 24 Dec 2026 14:14:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VIHZY6ZdloP2; Thu, 24 Dec 2026 14:14:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 93C2D40AF0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121661;
	b=AZb780hgIY6YWDNnTS5NUfMZJwPjdvbDpjjPDS0y/FDhp4xxvgfQ/aG+Z5kqRdneCR7/
	 09ED4O5ZcwVkxdH/nvTpbDYARcf7Xv9yB9sGLYKLf+DLN0T8EsrEAzLuxCAWQBlLOqiS+
	 LIwiDq3/Ty0FJ27SHpBJ4IhSEoP6R5AXtAgPxc2q10wQR0owGu21SKhWnFML+7TCotQDF
	 KtDFB6u8tj1ZxPJtyY4EJrAOys0tWCOnMrHJrLaR6qUuFbjPCPOLHkNEAYNkG3EnpDtZD
	 H5FDAVhqVaKARd8LHbyeQ+Akkz4suvfpqrBx/o8y7m0o0pLUn2eLEOSV5oM1RDOf6Cg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121661;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Pmkv7V3+R7AzFbRpfU/82Dq65LIUlI51DJzMPbmarmU=;
	b=epGpmYsx9ZAj6x8Z5rTIUZovUeUvvSrz3fmR13Z4OFZfh4lBQJpHJDQCI95ANoUkLQYY
	 zeNU1dPMWJZCh4UEgeRK6SgWU9L8xEN5lKI7w6Ea2IIL/5qNq+9jHqCbizVBv13GeDUok
	 PRZabc7a7lBK+ZVQ+QC2DkCGLRaa+WM3m7zKyyCFb0TP/qdgxNNmu7GQJQunmpmdgODf+
	 7ga1CX3HMBZdh65NvUP/zhbX/KjXi1CuUyQySJAesy8FN2OKyD0sO/Ul9wRR8tytIp0eK
	 vBe9G/l8wCJz5rLbI85EBo5fyj4hpCkRtLF5tA1agzlpYvF8wyzIGxl8DlEJ09xAYWg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121661;
	bh=Pmkv7V3+R7AzFbRpfU/82Dq65LIUlI51DJzMPbmarmU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=GxLHRVFZ31nLEOCCWN3ljON2ngLp4QiYaLWYnF15msIdHhNPPTpBjCNn1YiYWlq64
	 fmy7TecdRXmL6455ZSAMLptbHofzhXAqrRkJEkKLCml3WxCF/bpcm9kRYiLP7jnQ8X
	 7rDdtEZSv263mM9ozdJ2Rp0QPELwBZq7W7iRjrRmY7UpnFChObgxKw3a60I20eHPsB
	 JEjCBdiq+QEwgEJw43EBrxwsEyl5yJ5aOefWJIqXcbwyYdyHtaGza2HaIV20T4jqlB
	 SRsghEE0v2k6Ym0wQ22k15fxukfimcjIMiFzJw+5aAnImrfk6IlRBF/mswgi6vBz6/
	 FTQrmVE9no08g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 93C2D40AF0;
	Thu, 24 Dec 2026 14:14:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E113C3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:14:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C71D160714
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:14:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9FUTdhUXkCEW for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:14:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 58FA4606EB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 58FA4606EB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:14:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 1FA371A1BDF;
 Thu, 24 Dec 2026 14:14:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D374C604ED;
 Thu, 24 Dec 2026 14:14:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 54C76105000BC; Thu, 24 Dec 2026 15:14:08 +0100 (CET)
Date: Thu, 24 Dec 2026 15:14:07 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Anand Gadiyar <gadiyar@ti.com>, 
 Bryan Brattlof <bb@ti.com>, Dick Olsson <hi@senzilla.io>,
 Dinh Nguyen <dinguyen@kernel.org>, 
 Jagan Teki <jagan@amarulasolutions.com>, Julien Olivain <ju.o@free.fr>, 
 Roberto Medina <robertoxmed@gmail.com>, Sergey Matyukevich <geomatsi@gmail.com>,
 Vincent =?utf-8?Q?Stehl=C3=A9?= <vincent.stehle@arm.com>,
 Xuanhao Shi <X15000177@gmail.com>
Message-ID: <ay0oSTBDwQNsZuOn@windsurf>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
 <1dd6bad1f1aee1578b5358505ab7b31e97728df1.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <1dd6bad1f1aee1578b5358505ab7b31e97728df1.1798074661.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 19/21] boot/arm-trusted-firmware: fetch git
 submodules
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 07:57:42AM +0100, Giulio Benetti wrote:

> diff --git a/board/altera/agilex5/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/altera/agilex5/patches/arm-trusted-firmware/arm-trusted-firmware.hash
> index 5a935a0d16..251ef73b61 100644
> --- a/board/altera/agilex5/patches/arm-trusted-firmware/arm-trusted-firmware.hash
> +++ b/board/altera/agilex5/patches/arm-trusted-firmware/arm-trusted-firmware.hash
> @@ -1,2 +1,2 @@
>  # Locally calculated
> -sha256  59bed1328131f1eb1ee10f16c94d8f0bbf5600d7573d42d0cf987b8edffe2f6a  arm-trusted-firmware-QPDS26.1.1_REL_GSRD_PR-git4.tar.gz
> +sha256  286cc8ec0a985f8721ae488e4ded2e1a733038980f0473272b7dd33fbd8885ef  arm-trusted-firmware-QPDS26.1.1_REL_GSRD_PR-git4.tar.gz

We cannot do this change, as it changes the contents of the files
without changing their names. So any cached file locally available on
users machines, on their BR2_PRIMARY_SITE or on sources.buildroot.net
is now wrong.

Imagine that some people will be using Buildroot before your change
and other people after your change. Those two set of people will
"disagree" on what those files should contain.

So this whole change is unfortunately not feasible as-is :/

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
