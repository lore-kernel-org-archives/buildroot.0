Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBA1606A335
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=O9Qi4ODm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 060E980A8C;
	Mon, 28 Dec 2026 16:23:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z1WU9Q5JVoSf; Mon, 28 Dec 2026 16:23:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3EBF380A82
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798475021;
	b=H7ZFD8ayImGkPbc3Gmmj/kKzttwbwA0wfq4MaAyVj4a6+7h5jPzN4d+asaK1EAXd/v5F
	 87C5Bsad6rg8kbEqiEN006t2gkGwRbn9bMI7YEt/xvQEPDNbtVn3IzrkyBFOnuLqF/mKj
	 S6xGx1tLFGqKGmfmZiwW/0JtdfETDsdpEzbxMk9bcqhsTH7hfam3+C4hid0IuYqynWNGi
	 /xemvpvWGEMK7asPUJo23yc/vd2yflTRQzysZHxRI5arojKelZpGhGXHdwkB4lpwMSafw
	 LEzZWXG8KoRJyKZbhQNyoA1WIzXhn/KsZ2bUwGZSbMOYx1OVm8phAVIBdZUcZD6a8dQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798475021;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=CooNRjhoa3vMCsUcJF5nMuXjCQoxhfycJ3tYGPP/0p8=;
	b=iW/P0l+F8IylYeCM/aP/mhnBUgPUwaFz0xXWe8rOrCJrW5nULksk3pcnfiEzAxwNhjRX
	 NcO4MXYbsgnYwWvH+b7QZPQmkuBqMQN4CVwtfKny2ishGYh6OvkK4vWkjOGwNbi692g6G
	 kbNMxnj0s08LxdrOqrZYJkMgEUHDrUkym5+tON4xAw1+rUDMaL5r6eJDg/a0miKlHfNbz
	 bE/9WHEJr11VHtYCjmSdTjJPu/W4oEUJMrT630io/Gdfz/yESIDGZ1Rj9vfl8CV1mT4Dh
	 LSfldw705xZmmrnp+8dvz/IuzB+U9G/ydFpt4PkzAhAdI2Y9QYTeWv6UCsWZMkYOQDA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798475021;
	bh=CooNRjhoa3vMCsUcJF5nMuXjCQoxhfycJ3tYGPP/0p8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=O9Qi4ODmrO5yTT5vwEw4Z/J8Ke3omx62lQPmVoCYjzpcSXAdgZ4PD0QF2ogncnlLQ
	 BMSC4/3EYqJE4+xlvS/TSfPcDPUh/u7a3/+U9RPov7V7DutexQJuLL1kt059FjW1K2
	 GFCr52WC/0m0Gl74ntimIbz2Bq6ODNk9crFsALSHZVnVo13oVmBM/rFSHposbiv3gD
	 yA6naiBPT4HcWKb6HnWRWY0Ksk40685i6D7YKkyKNvTrkam9ldn2qAFS0HczZ9Hv4V
	 x23/NJ2I9jlMRQWl+K9TB2L1Xhn73o+Ulnpes+h7OnnvEB6Lx+JvaUZITosXDqTMPp
	 dVLA6aMKrBWFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3EBF380A82;
	Mon, 28 Dec 2026 16:23:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E8CEA2FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:23:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CE96980A82
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:23:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lm0FidMpvMPq for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:23:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ED52880A80
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ED52880A80
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:23:38 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id B7F3BC12D65;
 Mon, 28 Dec 2026 16:23:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E2E6260776;
 Mon, 28 Dec 2026 16:23:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D5D2D11550051; Mon, 28 Dec 2026 17:23:34 +0100 (CET)
Date: Mon, 28 Dec 2026 17:23:34 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azKNA5wrBiOeR_kb@windsurf>
References: <20261228170951.1736483-02-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228170951.1736483-02-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/swugenerator: bump to version 0.10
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 05:10:07PM +0100, Giulio Benetti wrote:
> Changes since 0.9:
> https://github.com/sbabic/swugenerator/compare/0.9...0.10
> 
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
