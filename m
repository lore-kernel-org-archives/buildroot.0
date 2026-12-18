Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46E7606A32E
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 10:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AuNgKRJQ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=bJmPkjDX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7DC9E60AC8;
	Fri, 18 Dec 2026 10:27:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KkPo6A_sh1-m; Fri, 18 Dec 2026 10:27:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A1DB660884
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797589666;
	b=D62J7G9j4xlFIoF/VM0wCeZu5XqqDmGFcA3C+zlLIM2BrESUjVLeL+IbQAeK+SSluwbG
	 +8a8JwUr4BdCKIfDzWzmOD/jPFYHr4goKs1u8U0KbWEawpdO0hoCHcW5MARL/RkGZy06b
	 6CFyr4hCE9KbkKtdsWHbN+7EsVfa3RnT63IhNxDzMlAudmXbOwtLMZNvtes/AeS9SiX1b
	 RDsiq6wkSmhF5ppkDlzxrIZuWrho41p5tquO3bztXWNM+OyRRAtRqCZx4p3CWyOrxP5cj
	 MVLORxx7/xALTVZVdTfT66IXykx4Mpy7X2onFyNMglO9nvR4J9/Xqz5S7XpbUftZISA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589666;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mqzueliwYzYNlgFqURi73RUid19QyNe1g3YzZefExzI=;
	b=rNelIopYPLL2IrN8jNvp/F0bKGf01xzV0Qp1I54GdvGN6r8E9nsLdbQNfVtrBF8mhZmp
	 y24ByUe7hc4PDsrC0SyKdtr+ZuIyLGf7UJJypVfosk8+Co5JENy139FrmeTlR9diVi0gF
	 ECpOsIJUtUk2qOO5UenmqWxQt/UVjCIxGbOCqsOqws8x46+XA9ekNVnOkzczd84Ka22hA
	 M1ijOaE8MqBIo8oWM620RYQFlxPNbUgCpO6fyint0JoPiCfs6ZPqkdwZnvvP26Gz/Hm+U
	 v8M4Gtb9QdtgHP/kl3qM8YFz5Ek5xpV8GwMZJCFfexGUPd9OAXc+rhDi7HVZr+TOhPw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797589666;
	bh=mqzueliwYzYNlgFqURi73RUid19QyNe1g3YzZefExzI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AuNgKRJQPnRHpRzYXtWRl/Bdnaaas/AiOREo802LoovWbOjFghfyAGKI2IV69MgzK
	 PAVN1Qakt1bl7wmuMnjPtRiTuM4n1q6II4Tl43do14/I8knFMOXDhW3CBX432hHQLk
	 GBddHxnULtHAiYGLqN7XM772ZfydKfyGfgo9MZIFr0z1YxIo287Hn8NAMxG7h/pTXF
	 CfpsfuEil1KQjBJjoTRatoTIkk3fv+sl3cQoVsa5CvKsfNwUYf0+X47UAcml5tozng
	 QYe1691oMzgPgHdWZcpym8OigCfO0qvsz2nFFbkKJYEOFGGBSzGDwhUxm0SQ6zROJw
	 irWX5soSc6eWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A1DB660884;
	Fri, 18 Dec 2026 10:27:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4DA681BF
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:27:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3FD4240286
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:27:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PaZHAT6PVz2F for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 10:27:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 60FD840128
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=bJmPkjDX
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 60FD840128
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:27:41 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=bJmPkjDXB9BHFFgSlxhDKIEan1OwljPnM8nMWK8pzPR9xUg1OZ2wfrXfUI1jyW7l4RBAGveovFiBZ8Yvb6gMWhGW60/jBDwDZ6aJLHABB2UuubHrn8Hbpa/Ahunj/XgO5xwPX5sMxmmc9hdy2sIOb9FrEgicjqMIilbYggy9cxvFSe10WIvDzyy9vle53+rksG1pue5NJNnqhf0kN+r5xNbISZEOrE3jsB2uDBTS2jixcnMrXNz7GAduCjcZcjps8mLkZDnExxYNn5Gat/5JU+czz7ep515ydwLc/+GtWwxIEX80Y4r4iaWKUQZs/GsUQp8lTDMlZ9oyGLK8nrrHXg==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=faGjcdgg/HxEymes/qCFiz5dtXVfe0Dl6yGywdC0wfY=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 108850;
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 18 Dec 2026 10:27:38 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xeVBZ-00000009xnQ-0Q0J;
 Fri, 18 Dec 2026 11:27:37 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261216170427.105229-2-bernd@kuhls.net> (Bernd Kuhls's message
 of "Wed, 16 Dec 2026 18:04:27 +0100")
References: <20261216170427.105229-1-bernd@kuhls.net>
 <20261216170427.105229-2-bernd@kuhls.net>
Date: Fri, 18 Dec 2026 11:27:37 +0100
Message-ID: <87wlp6g9ye.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2/2] package/kodi-pvr-waipu: bump version to
 22.11.0-Piers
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > https://github.com/flubshi/pvr.waipu/releases/tag/22.11.0-Piers
 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
