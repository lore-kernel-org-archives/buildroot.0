Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22813606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 09:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bu2byPf9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 01DF280662;
	Tue, 29 Dec 2026 09:11:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g2zI3b8InieV; Tue, 29 Dec 2026 09:11:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2D00C806B4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798535509;
	b=kY6mbTFC3vR8C8T011AYNIdXaHH1jNsahVCMhEmLUhFscW9TTSCI96oXn7sxSal8SvlP
	 POQkfucwehAIH5guoBz8vQM3bKzMMuEmgBXsU/Qq5VG6pcn+dAbSrYM3lPYtH+pBc5Ay+
	 3ve8ZCN5YeI0KAj0XbzOJTs4zRY+MYzX1eiDGxV6I019KYeY97uvkwcOj5h8+WkdCJPvR
	 WKZsXONAkc1bQ4sHXS7XU84yt0sJVLKscX7VNJzwEOSpLsssL5cYcoJC4bAZbqh0tms+O
	 Y1pRYm6MLv7xVxDcwRM25hRenBb3OQOvH1QVOtBjDuWyEZnhBW+icAE9rgs0ArdrdFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798535509;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dutSr27Jq+da9UoDPBYT+tWvXSpwgA93WyLHPbobsN4=;
	b=lEd15vWd5VGKm8Pnh3Qp4R3kiwzTiep2VGJi00E8jeDWykcfXxwGv6xYXfIWceMwA3wq
	 mokldCN19W9aCfLEs5+Pd2njdEYaNxq4+J9o3ZP04xmsdvsh7QqzfB28WcsgNwqqtOsP/
	 Go2p/JevCEOw1kO3rHDK32oj0xbkUgIFan0kn/+9qjh3/hYbQhhLwSsOFwQlQDyMnzo3Y
	 3MVXd1ZExZhZb66XGXc5vQDq+6KLsHse2l+ZgQL8faBqyXmk2c9DpDzaYimYgGgZYT+CH
	 LNdg+qcRI1dA/uQkNlwJfm1MGl15e4q9AZNjEBbikfmr3fcjV4NjrbvcyeKSzlf2NzQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798535509;
	bh=dutSr27Jq+da9UoDPBYT+tWvXSpwgA93WyLHPbobsN4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=bu2byPf95pTs4Q0vku5DJBGkLmf8FH0vS7VI7BLAlc0jjnrGg9voaf5UiSXAF7vqW
	 KiQbj+KCSlxwLZ65cxZ7n+J/HWUjZjwW+AEs/R5kwQeu0wVgp3MHO0TZcKGkHbdqHW
	 WTN3SmzTULRdrbOv9ai4VTYSLl74Zy2s2ugZNrMXWCcy7jZHFhp900/TitTavRjX1+
	 LL7GdmeZx+HAqvwlkggglBkexTewg32kQfoxnHw2j698kk3C223xFMKqaHqaadAhsU
	 7p7reukmLP75cL+puoxdkQQ2vYEUHylJONbpt2w6OOKR0SuaRUZBvTbR2L75wsrNqh
	 n22IXYrr+W9iA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D00C806B4;
	Tue, 29 Dec 2026 09:11:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 88E4849E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:11:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 862DF806B4
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:11:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YVE7w67bIIyJ for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 09:11:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9A18280662
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9A18280662
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:11:46 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id A9C2CC12D6C;
 Tue, 29 Dec 2026 09:11:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5368860772;
 Tue, 29 Dec 2026 09:11:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8149511550051; Tue, 29 Dec 2026 10:11:43 +0100 (CET)
Date: Tue, 29 Dec 2026 10:11:41 +0100
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azN5RjoaHQslRUr6@windsurf>
References: <20261229061344.1472090-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229061344.1472090-1-jerrysteve1101@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/fastfetch: needs wchar support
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

On Tue, Dec 29, 2026 at 02:13:23PM +0800, Jun Yan wrote:
> fastfetch builds src/detection/gpu/gpu_windows.c on Linux as well (for
> WSL GPU detection), and d3dkmthk.h includes <uchar.h> on non-Windows to
> get char16_t. uClibc-ng only installs <uchar.h> when wchar support is
> enabled, so the build fails with:
> 
>   src/detection/gpu/d3dkmthk.h:13:14: fatal error: uchar.h: No such file or directory
> 
> Add a dependency on BR2_USE_WCHAR and update the comment.
> 
> Fixes: https://autobuild.buildroot.org/results/1c721c1fa06a5e1c80e13bd3541be4dc6e29fb93
> 
> Fixes: 2c25aaddc430 ("package/fastfetch: new package")
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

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
