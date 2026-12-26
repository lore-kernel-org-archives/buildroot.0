Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854A4606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 12:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=p/LtE+ND
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 60B1980C73;
	Sat, 26 Dec 2026 12:59:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id efmnbLlgrJ6P; Sat, 26 Dec 2026 12:59:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7CA9F80C4D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798289988;
	b=tP6SnOFDemGM/ug2Jctm/P4MsixMASlMcT6KGq8dxTor0SLtv/trtGZqDl2yIXFNVVUz
	 NlXg4Eu7YbUM5Wz6Q79NBjVzD7Ex1Ad4BsTXt5/YHJVyEaw4QlXMLf30aq1O4nEytsO81
	 BlU73bMtmesJqtRjwXljtkLO76DuiLfkDGt2dGppSNuccje8C7Gyvyoe5ghewLsO+f67F
	 N/cfDC/sb69TAFm8VWvmVrvbewggTtp2D2vImg7lvizZZt9gJAPw1CtFxI7y180s3ilHd
	 O01rYkeLKESTsOmHG31SITEFwu4WHCpZY5OlFUAsOD3YwXWkqpGVkOTOGwH5rA630sQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798289988;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=KXMAPttGuOwuAveljzF8wPl8bVIcvbuCJ7LkWFw5nBs=;
	b=Z/ZxREk/z63LrevsCRuatevDbFZKI75Bz5Yhjg25G/4ChW2zzSpJBjWEShuYUOw1lNLt
	 od8GEUNWUdJBL4cueOeI9D/TAYF0qLxBFe/bCJF0QVw/rb2ehNAH0yGmfyja3cFKWAjd0
	 JcOlAhSD9ktKO4FKHEAwKmu89zD6dWuw7SoIvua6eq6yVxTu9H9DU9Xs8oq2MpWTHBH7i
	 RRDwUukWzMhbzGNIoLsIijJQ9VUMUWt8R9F8qEC1v9CBGx/J5w2OYTOBuO2R3fnDDoVi/
	 nek3SOU6eGrFgTTj3hAjEr6Y+Wl4zCxHdRTltdUIrHYZlq4fVj8VyMTNArSnv2EE5Cg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798289988;
	bh=KXMAPttGuOwuAveljzF8wPl8bVIcvbuCJ7LkWFw5nBs=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=p/LtE+NDYngCZlwlDj9RkjKnSyDV0x1YMqjYsz2jhsLH2O9GDG3GOD3FYaCEz/Xz/
	 ucLI1Ng8ApYEEdAyS7n8huSeuOLBh+c2FDOUbwiTmB2pHhL0iUM92Q68rr8GmATz5F
	 JSWnhNFnlOsDI9YIfL3+6dX3o01v5lqD0i57X5kV4rt/mT6hjTkGcKNhYxO/zlSizz
	 /slzVu+S255Xuqlg+IWAEveisBCw0mCs+KP7Aw/aburz0TD3pdw+4gb8uZxW/VKSUj
	 OGAYzpdviDnPgnuuL18Gg6+aQQ7Ug8oEu30ldj+/GOc2oqabtHG1AHUYVO1TGHKkWP
	 +FLUqoADEX0rQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7CA9F80C4D;
	Sat, 26 Dec 2026 12:59:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CC88A2A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:59:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BE47680C4D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:59:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id apnsIDmGCQyt for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 12:59:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1DD9880C47
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1DD9880C47
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:59:45 +0000 (UTC)
Received: from bubutux.localdomain (unknown [79.140.117.108])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id A1FBB2C855AF;
 Sat, 26 Dec 2026 13:59:43 +0100 (CET)
To: buildroot@buildroot.org,
	Fengwei Tan <tfx2001@outlook.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Sat, 26 Dec 2026 13:59:36 +0100
Message-ID: <20261226125939.732625-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SY8P300MB00410AE45C0FACDCE563ABFEB524A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00410AE45C0FACDCE563ABFEB524A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2] DEVELOPERS: add Fengwei Tan for
 gstreamer1 packages
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 13:42, Fengwei Tan wrote:
> I am willing to help maintain the gstreamer1 package family.
>
> Signed-off-by: Fengwei Tan <tfx2001@outlook.com>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
