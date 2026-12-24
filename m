Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A924B606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r23RBnNh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 80F1040BF5;
	Thu, 24 Dec 2026 09:18:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sBzl-Aa7zIgx; Thu, 24 Dec 2026 09:18:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 93E4940C23
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798103935;
	b=CJaB8scCiN0mfvveNy/Iraao5QP+s4oNETVEVaAbFH5kI1trLu4nkqTFmnvaIpUkqngG
	 hRaeT1/AglDdg60sRHmX4Vi/f5jLFTCeXhcPjhLaTNSFlxkY3X3xPOeh2CGZpwOnZJkEQ
	 0wl5oZjFCAF/HScOHKjN25nq9j/ymrZDr7xselVBGwcNMYXOFgu1whsNOyk2qXpEtCQMK
	 u7jElcufqkcEaJPUscOS7CVZOpQyNpG0pYzgjEOywFVRjJwbBP/9Geb7ASuvHc5EnrU+L
	 +UVHx9rJuBkrV8tXfVMryNryE7YFB0dDDTXHGM4cfeiqdQojUoALUM42+xLbIgw15tg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798103935;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vIBeS892PA0tz/4gGRRNGch8t8iTOFE/jGEYB7rM0lM=;
	b=RevfObY0644+sQCeV8nyzszLQ9NZmOjp45h9Jxah7FMs8ivlkq30TWk/f8+t7OYfAnBi
	 6oSyy+Auv588TzUIsl438OCdQYmPHYhcI9OdAWWoluPr4qeJ2kRCS0lXzifUYPH918E5Q
	 hXTH9CJeujz429F2ug0ifQBToMGO50mpDpnQOoyIARo0qIxv/m3sIgqftuWUAlDuFF0ww
	 nIErN4SSOr8d400RzEumm1HKoSMfP7y7PY16vbxzlWUgI0I1Nzg3gxbLeALvJq0rjrBzh
	 k+TWXJKYLXFEiNf5oet8nM+eWQT4/PcJu8nBfvmz1vT/HNYTud7wYjnHYdLICM0yWHA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798103935;
	bh=vIBeS892PA0tz/4gGRRNGch8t8iTOFE/jGEYB7rM0lM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=r23RBnNhRGJN2RIXDyOBimrcFQWhp07W/7JeO1yI4xYoP0V0yOIqqK1zzf1wXxsU7
	 2SL+nTCMn10S68asxZV6r9AWiidr/a1LDZNpdaVsUlT1Lcpp3KyzzilgccN8S2PTPg
	 B9K3hV5aD34ntbwx07Y/Ga9qhE8rPKLVZOrBO/KHkJe56xLLuONtaAZ68s11ng8m63
	 wXQh0ePTBL6IPb9GiLmVvuKJ2qDBIp/C9W57g1LTwc5vkHsiJ8BGRYsoZnoh5zltvs
	 gOAzSe9rTucjvkuvISbuCSjO+y/qVFMs7PVtPPbR+YlNP2iG1903m7tmwk3bn/Hx0u
	 vDiiDsm2uOf3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 93E4940C23;
	Thu, 24 Dec 2026 09:18:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 892B075
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:18:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7ABF5400B3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:18:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UjE3QyMXtehL for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:18:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 75D674008F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 75D674008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:18:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 07551C10B4A;
 Thu, 24 Dec 2026 09:18:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BEAF5604ED;
 Thu, 24 Dec 2026 09:18:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 11E2E103C0F9C; Thu, 24 Dec 2026 10:18:48 +0100 (CET)
Date: Thu, 24 Dec 2026 10:18:48 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ayzjdXfe9tWh2LAo@windsurf>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
 <47715f08b52531f14635da2c529589af62418883.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <47715f08b52531f14635da2c529589af62418883.1798058051.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 10/10] package/opensc: fix build with
 LibreSSL on i386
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 09:34:54PM +0100, Giulio Benetti wrote:
> LibreSSL defines DES_LONG as unsigned long on i386. The unsigned int
> pointers passed to DES_encrypt1() and DES_encrypt3() are incompatible
> with that type, which GCC 14 diagnoses as an error.
> 
> Use DES_LONG for both input buffers and remove the pointer casts.
> 
> Fixes:
> https://autobuild.buildroot.org/results/b4d383f17f097dfa5a2feab1808eaf634a876bba
> 
> Fixes: 5eb0203cb05c ("package/gcc: add version 14.x")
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
