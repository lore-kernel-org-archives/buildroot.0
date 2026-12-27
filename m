Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AE8606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 20:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EaMNYiYS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 60E23605B1;
	Sun, 27 Dec 2026 20:57:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vxosDKHX-Yql; Sun, 27 Dec 2026 20:57:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 88F43605D4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798405068;
	b=gMYSC9H7l5LkeMjcYFhfMNU/Rin3eS5E+wfqF57bgskVwfaEWKQqejoJoyzsPsuO3rQw
	 zrV3ZWGtw+2KmwIn51C4McLh8JRgcGxba7yXayNYv3sfisHeA2F+x3xcxqxxC+aWaGkgw
	 eGTn060gV9VY90N3uYzRu9bpkfA5ysvURPYqCBHwNeleP2tdpXIC0l2yR14aW20gcOD4y
	 NUzdKtY07T1mV1G4t0HVPdc5bPH3rvDSTY22euob1c99Ct+qKZnZ5BhclZsCubfsLPv0F
	 YHMPryKbe+mHHNOVLsBNoiQZVBxPIfLd6CWJwiJzXwF9UK/PGAd4Ajlz3JoomP97Zmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798405068;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vXjd51Dg3UXI5OL67pG+vII9QzxniDku9QB5ap0tCQs=;
	b=ZruYcZ4ixwb7YtNswnpPiOKw8LH1lUbuk/MrQ2Csr/S4qP6+W8f0r+Hck3xPCr40X5DC
	 IO8ifiH+KPISU7EKsChvhxf0H2dTbiAcro/g9mCp61cbmraJ27zPfCBF4gOTHeIY+YPOK
	 9q/BfnHsHxX5ZPCedm2gK7ON+G49hN3+vsGhSYdFa6FxVl+ja7XOG8bXfNd7Diipmkned
	 XuzLj7tRLeM5GyBLpbU/HTV7MnUj2xBOKhf7l5/VaKId1ZrvbFcFPAeyXgzKM/18Qg9rk
	 CSGqfcnRWmzPT4ReQi6d7W0wW1fN8yXcJDYGCPh4myWwJkrE39WgzVQ6nBlQreJNF2g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798405068;
	bh=vXjd51Dg3UXI5OL67pG+vII9QzxniDku9QB5ap0tCQs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=EaMNYiYSWgXaGUgkVJhIGl6oPwaaAudHAYh53eLlRps3AbwuKYIXhGLJmqEIhd1kX
	 N+q5SXW96ABcJKTbWzSRttyJoNIziyb65h85pQ822vW1FvjjbXWuTm160ikGJWChbK
	 tKsiYuiUC1ScDI3A+7NUA4IUxPMwR59obFPwYeVLgWTmoSC+0ti6x7JLSeo0Je0gyg
	 YadJ2Fy4I1WpfReYc/pp8Rfu6l/rJl8fICzmkwGJyDlNgLG25tE2OnHv/z+1AsVIgB
	 KTtF6kV51tfcEmlRUbNw+Tkh8nzgkVqKSZ1HR2qbqrZOrD7dUC8ApxgPh1rCHwh0K0
	 EGiueudz3OdQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 88F43605D4;
	Sun, 27 Dec 2026 20:57:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 804F443
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:57:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 66423605F4
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:57:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wmF_Bc_eKhFD for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 20:57:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5A392605B1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5A392605B1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:57:46 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 6CD60C12D4C;
 Sun, 27 Dec 2026 20:57:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7A5B0604C9;
 Sun, 27 Dec 2026 20:57:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 64E8111550051; Sun, 27 Dec 2026 21:57:43 +0100 (CET)
Date: Sun, 27 Dec 2026 21:57:42 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <azF7wyycvzEqrBOM@windsurf>
References: <20261227190351.1477436-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261227190351.1477436-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/fwupd: use the upstream libintl fix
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

On Sun, Dec 27, 2026 at 08:03:51PM +0100, Yegor Yefremov wrote:
> Backport the upstream commit that links fwupd with libintl when needed,
> and drop the $(TARGET_NLS_LIBS) workaround added in commit 059adf68fd9e
> ("package/fwupd: fix build with NLS and a separate libintl").
> 
> Suggested-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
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
