Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4841606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 21:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pW17O2UT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A1CC38091C;
	Sun, 27 Dec 2026 21:23:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I8-zEE97g_Ap; Sun, 27 Dec 2026 21:23:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C8D0F808D9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798406630;
	b=GaldTRS/hdD5fRlVkjkR775JNaBGof1WzAH3BPiaOFuvhOcsTzdxAhJadSVWGDJth43G
	 e6tpH8fA+B+tVU4TnIqrR3JmmX28+vaoyEiriwIv4ZWoP94B6sgubJOybNDRXYxzq2CCK
	 qreCAoodv6YiLf8UQYjnkrXHVIK8/Gdhxc8UauOnNY+iVCT+JGrMLUcCAE5xG2F4MQkrc
	 ObkPI0GV/wWZ6b1qgQTHZJjBYqXkFeEo9LEKbBFLpkY65tJC909U2RzOUqb4FBsaLs+8y
	 W8azOut3GkshkdeiPWqIIibFRDCsFaOA1kcEhqUYmaosNKRU4ZVp4B/nL7OWa3Ch/xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798406630;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/5Yn6ged/lzDW3xQhbpkq4tPtYCbMnWkh0azSWSJcOg=;
	b=ntIemdOVuObYK1tKmeKHV46LW9Y2v+z/03+LZhi8knaXSfVnp7xkNuL0zHbUIK6U8An0
	 NvNJP2IUJwwkh87KJ4PkMzOCyWJ4hF0IJ1wC3vLRPlzMROn5cbKsiAoSv/7cXu9P0E1Tv
	 va/ZEvLdTFRJkfPYekM5EPxaRfXOfBkK/DSGARetBALsGWFJcuTS+5VB0o9drpq70YFdZ
	 2iB8lazQZZRAOaEqJDBLgYhaG1yWVa/G43kNtffSzTqkWMKsuuLfm70+TSqZDo/qn0a+z
	 Ej4t6PQGtjqUuxNQnEmoT6QegTfnsnCvxIizWe+P2F0FWxP5pBCJ2N9qWAM9zcyzy3Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798406630;
	bh=/5Yn6ged/lzDW3xQhbpkq4tPtYCbMnWkh0azSWSJcOg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=pW17O2UT2X9IyoQ1sNcvcMfCVOeRoEgKn3DqjCvwQyRzVJ8X23+hYLGeCFZY0+cbL
	 aTmD2DfNEzitPxrmLNMsh+OLvMcl49Do8tPx3mRNIV0nzuXfaKe7qrOA6UnIGqKEwI
	 3GwsXEtTRP6dfuWxJaPe3dJYkbMzyZO5Ekwy+Eb9lmeLXXAtFCg7++p19wyexLYO3w
	 G5FwO3sxOFhhxxCwyDQyUYQHzSnADnHfZSl27+Ro3CfGa4Ayn1r3C2NvyiHXHw6VZ6
	 HwK0SC/RLqT1yD5wT0nC+T7710DRI6GP7YOA6JiO8OJuGva86/CMIJcAyZucLX4eeX
	 5A+1btMCTK1XA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C8D0F808D9;
	Sun, 27 Dec 2026 21:23:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 615ECD3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:23:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 52FD7808D9
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:23:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eC1w6SSPUHF8 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 21:23:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 44D2A807D5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 44D2A807D5
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:23:47 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id AA438C12D4B;
 Sun, 27 Dec 2026 21:23:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BEC44604C9;
 Sun, 27 Dec 2026 21:23:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B048311550051; Sun, 27 Dec 2026 22:23:42 +0100 (CET)
Date: Sun, 27 Dec 2026 22:23:41 +0100
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: buildroot@buildroot.org, Eric Le Bihan <eric.le.bihan.dev@free.fr>, 
 =?utf-8?B?S8O2cnk=?= Maincent <kory.maincent@bootlin.com>,
 Lothar Felten <lothar.felten@gmail.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Message-ID: <azGB2Qy3szdggGrZ@windsurf>
References: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
 <20261210-ti-sgx-updates-bbb-v1-1-9fa12ce11d8d@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210-ti-sgx-updates-bbb-v1-1-9fa12ce11d8d@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/5] package/ti-sgx-um: remove stale target
 hook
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

On Thu, Dec 10, 2026 at 08:54:09PM +0100, Luca Ceresoli via buildroot wrote:
> TI_SGX_UM_INSTALL_CONF was removed by commit c38b5566fe34
> ("package/ti-sgx-{km, um, demos}: bump to latest TI version") but is still
> mentioned in the target hooks.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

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
