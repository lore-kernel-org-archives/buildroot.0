Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AE7606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 09:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CXBExjoR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 867CE808D8;
	Tue, 29 Dec 2026 09:11:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 23C9LjjwJfis; Tue, 29 Dec 2026 09:11:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 90600808C0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798535486;
	b=rIBA2ZgoLk+32AJqu4BjSdrxbAU9686NQKQu6kDZa7ir4T/dtaEp2hCBzhwH4T0j26nw
	 tYiwFvc9+w4dh7uo0e+ItsSHtHRzB+4tjlHjzhB7FeYWzajMwecECyQX8xMh+qy/Rz+0a
	 IKuGWu+1FYc8BuDDpdSO3vtMTJklFuzVrhLbxa5qczCpYh1FJeRqyf6zQhRfHZ9oSz7Ty
	 E9gxaIRCoVDQnO3HbOA0Al+RuKX0nGl4QKUD4ayZ9FNjZ9Dh0h/bNUOSXiA+vNiN7K1rY
	 y9BAU/8n442rAs1zaXOIK1fCCL9/eMum3T1lOn/rfPhXYuKG9d6g7/XUIJl+zWA63LQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798535486;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=CR83A3c9Cz+L9N2KDAapyj+T1C78GDAdTEBjTHx7SmI=;
	b=Q7EamuWdHbfNvWEwB3K/ZzcIPAmpHD9sZkMsseTZuzCtfVAc+PC2vcCn0kq6PRup6H34
	 OSEXoA4eEaoxouI7hf0Z4jgH7W3BrNt6wIm2eUIEPRV7VjPQhoowJBkhg2WmfDNPwHEV9
	 CdPqvTBzwxoGcmWs9JUFyuDXtCq8UTuxhzuaYdd4LvmM+j6mEk3jgs+xSfhn56WCdRlQ5
	 IGO5s0XsO17A/tDC6vtFyIJSTlzyPWM4LmaAX+pkgmfvm/cB3luV7Rmq7QxapuD77wsY0
	 +EVvOHtYtT4NB0mFZ6C1R9fx/qcg5v/+TUUZnfoOQacQHCcpPV0GueMWzSX5sQEsSMg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798535486;
	bh=CR83A3c9Cz+L9N2KDAapyj+T1C78GDAdTEBjTHx7SmI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CXBExjoR/lMhEWFydDQB1CUbVTqw0nTO5mfaXsky8faZ2aUk7bB/3HkGKzfRVwjgz
	 7I/dNnygRqeBUnW5kGpmNj1w48d2R5F8CzVL1jkwiKWPcesQL3xnZ0y96FLsHUW3T5
	 XLhWNDzSna0ZrGBTqcmZCxE8SdUx3PCt1kldN2yzZOt14ZHfRx5hC65cVNP+YV/CmF
	 KDxQw6LrMjNaLV5Fytxpmx7BP9OIFPIYlTAKVSM1NaIyRCpQB0Zfg4UO2mVxlNJVB5
	 PPh+G0/se14fb4WZNu0AjGYeA+NVJ/HzGhOsMEmANQkY4/sEnGoso8FnbBDNhhBrZh
	 8M50AFbPv5MGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 90600808C0;
	Tue, 29 Dec 2026 09:11:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 14C36D3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:11:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F3147403F5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:11:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xPo3BzCZXAa5 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 09:11:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 79FCF403F0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 79FCF403F0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:11:22 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id A3704C12D6C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:11:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4D5DB60772;
 Tue, 29 Dec 2026 09:11:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 932DF11550051; Tue, 29 Dec 2026 10:11:20 +0100 (CET)
Date: Tue, 29 Dec 2026 10:11:19 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azN5MuC9oNN2GDx7@windsurf>
References: <20261228185906.3458103-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228185906.3458103-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/fftw: bump version to 3.3.11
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

On Mon, Dec 28, 2026 at 07:59:06PM +0100, Yegor Yefremov via buildroot wrote:
> https://www.fftw.org/release-notes.html
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
