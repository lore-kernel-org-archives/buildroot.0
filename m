Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF36606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Iv0Zhzng
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 818EA40D46;
	Thu, 24 Dec 2026 09:10:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rurou3O0UKRX; Thu, 24 Dec 2026 09:10:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1BB2D40C84
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798103442;
	b=WYUNFcyQKTczHxl+9K7xyBbvUgyJ4xg8uKjtbPQo3wSOiGvGkt09K6oTB4pVZgVw6yJY
	 6g8H/FB6HROsNyoTcdp6ocQc8c3TOAtMimUBM67rKL/WNtRGupcvsHKE6WSpkohhTULFr
	 9FgJyX+/lyRc4xIUn29THXtJZQyzGRAxE8hrWDtb2fdj680KAdFW9MUHLlAYyXnYG2k0A
	 PhKnZN3LrDN72Aa/5F3fjLZHS3riK54CBWdi4Vrf/frsSSuERktZPYb/yU7VBRrKjckFq
	 woMdeZdH9j6m5+4eHg+rKfgwpdHKVhTSt8QU3mhhq0BBj4xIIOp7BTEkBLP5ihYVYGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798103442;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=iS5YRc+MoGK1exxH6AxEQTdG0yGKiT1LJXaNLYgMU2k=;
	b=mvdiYeadlNLvk42L+72xMfwS6yfQHpZkpSgJ5FmK+IYgho+Cx+N63Ad9tDGqMajOdut3
	 /TPE1VmkSMYgRaC7+WH5WC80F1yOzB3/3xpgOVSRg4Ruro9QqyWz6HkL0Z1YwToiaXRQ2
	 XUEafT42MjRXuHlHngF3NiWCVAI7/fHUYQRH67pR4QrOheRizTnPQOFsxGyXEFs0Ytr6A
	 cMsiiHTXk0VxhEz0bYKHmbRQsGkQ5ANBSR4n0XeCXc3wrd5ZVbh6lSRZ/bkMrzFHssiZt
	 dXGM+UaAUBDha3dn1aqGiBVZi6RRyBUrhz85agbKbF5CCl2pbiApBh0tiI9retVozOw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798103442;
	bh=iS5YRc+MoGK1exxH6AxEQTdG0yGKiT1LJXaNLYgMU2k=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Iv0Zhzngp/7u49sWGGEz9ETuKef8ZnK+f89sNvWj5TXzzpBMDTY61vttj0T9aQwRM
	 L4dM1kkrnFRz/9OODQhxZyjBNfhk2ZV2qSMiWEa5xh1EIG3xR22OUcQhQxppOi+FQn
	 AcrbxEKrxABDsGmir4xq3RACxECofBrdlsrVIOyg2CQZjHTKXfPa4L8HcUvEPgEXC+
	 1df2vmeLXOdx3Wc24Alcu/TtMDZGvVA+gHwiK/QEgahaoE4ZlXdFchdtgieWrtEYS/
	 TpfVogvbiBrcp1NcI3zCCoZlGyiyDB2/SiLhYSkbppFZQMNYLyl/W0pS763YpnrDVx
	 fgUGZWta7NfiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1BB2D40C84;
	Thu, 24 Dec 2026 09:10:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C1F61A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:10:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6E551810B0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:10:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JN4Xyxb8RfkT for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:10:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5D94A8108F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5D94A8108F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:10:38 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 533474E41A44
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:10:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 13E5A604ED;
 Thu, 24 Dec 2026 09:10:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 070BA103C0F9C; Thu, 24 Dec 2026 10:10:33 +0100 (CET)
Date: Thu, 24 Dec 2026 10:10:33 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ayzhg8B7pTEK10wj@windsurf>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
 <6d24faaf66402ba9963ba190eede455f72697091.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6d24faaf66402ba9963ba190eede455f72697091.1798058051.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 08/10] package/libks: require libopenssl for
 TLS support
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

On Wed, Dec 23, 2026 at 09:34:52PM +0100, Giulio Benetti wrote:
> The TLS code added between 2.0.5 and 2.0.11 calls SSL_has_pending(),
> which LibreSSL does not provide. Require libopenssl and simplify the
> selection of its engine support.
> 
> Fixes:
> https://autobuild.buildroot.org/results/50cf4df5e2022b58c165d60aae66bc3d88682ca7
> 
> Fixes: 69dbd64802e5 ("package/libks: bump version to 2.0.11")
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
