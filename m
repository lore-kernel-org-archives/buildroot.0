Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC4F606A31F
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 00:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kxW3JV8z
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4B47E807B3;
	Sat,  2 Jan 2027 00:02:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IfsdnD47XVUj; Sat,  2 Jan 2027 00:02:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6343080AAB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798848141;
	b=iNObD/crqGxK/3UujDafECCbuI11FEqPGcDZVks4snZQdB7MNYtJwaEJr7luvhcdgSPk
	 FEMZ4B4yf0Q2OovXvuKUVrS3vFuiO3Xk+wvHroE6af166bRwQPFyt0DUqRN/zfx9N0+z3
	 1i8UFTogPt8tNcfbECImLzxRSwjyKm9L/vD0qmsxg9Sbr8i5SCkpVI+JdBSKNV6NL2X98
	 Av3anCAc0oWtYHTFSQAys+nh0AiVsuWiAC3CevsJ8GDkPtUikwyJ1U4T+k9Iqjz0Gd9Zl
	 SAPmfA9lkaSz/Ke4Q8YLiwG9kQy46llN3Nhnp4HQBmJ6EVOUa3Gp+2xNMVOYZptyC1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798848141;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=egxpd5Rn2sklM6rHW0gAkqa39wGhUomqRoor68rFFSE=;
	b=dH7/JlyCA3/5HbC9pF7ZH54vOoHVhvty39I7G+QKFLTex8Ymwksv3kCxJDf8DI3S3dfQ
	 jX16ECjxs4DmhQ2ZqVNguUrQr0LabY6wYYsSwMr5QxDAAFGR/guDwIRiucIRtv6pOJlKc
	 20cxV9Xl9EaUz7RtG022p6ht15pX2O4QGTy2cYebvHhV+Ro3zxPu/3a66skec4estDonw
	 93OCeQ4WYr2Q2JGwE6lfVOGb91T6/FmoSxh/vScxouoO8xjG21lvXIWOJfvFtpwe6010v
	 5nma2kUtpxKVkHeoBql9H5iR/DkoHsTmBZYTL9/HSq1z8Jg9fvqIeiwSZnHJ3PyhEbQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798848141;
	bh=egxpd5Rn2sklM6rHW0gAkqa39wGhUomqRoor68rFFSE=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=kxW3JV8zLrig9jdkPuAPDGwLn2T97/AJ9k+yd6ln7wmayKZioH1JwHfHVCPTLD+VX
	 JwlFsIALqDVRMrxTvmEgjEXDwTH/7P43TJqK104+k3WY4s1qQ3/CJgTq4vvugMefhk
	 HTivLoEPzRyjzgZUGBAGJHFU5yS8vrbEneWfmCcf50PtM4W/hKG85CM3pDr1w8rfCe
	 vy23Y1T9JEsK99w1w8tOXazhYiyCZAKacxrdl5leZvG055RUd8GBHIsCgj72orXU9C
	 0U0P1mOkb1Wunqo9BRV7SvPXGXLY/+QyDmMm2o+laHhLZiDRq4upEAXS0GlAmxHy4i
	 uRvUxiMFtFzXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6343080AAB;
	Sat,  2 Jan 2027 00:02:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 78AE63C4
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 00:02:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5DB0380AAB
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 00:02:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cjza339a_ZSw for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 00:02:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6E7AB807B3
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com
 [IPv6:2a00:1450:4864:20::636])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6E7AB807B3
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 00:02:18 +0000 (UTC)
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c598afac7ebso1133845266b.1
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 16:02:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798848137; x=1799452937;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+O99a4CQSJ5N3r2kWmDlpEBJGt58Nkslts25otUCLCs=;
 b=2Zz6akjQbDz3oRHLtUSrQow9FH2OIxbhWVJomBTI14Y3N2RB+/7u+Z9blbRZQeg3I2
 CNIBLGJ2oj7KultxJJmS5zJR+BOpDrLmxGo0JbN8OTy2nYN0hwja1cgN7DZBbIE/ORxz
 Ha3easkesLxuzSu0kB47K3wplaOldy/coXxSzQseKp9ri563wohOwQujQTi7I/Eo+9Nz
 BryalCg+RN6lEjoMlcqVitQckiOEUPXy/DXtwtWI+JhUm2wDZYI1cWGUabtjPJAef0eE
 derbtvJC8tBpLWqV+rdPmzSGGWTC7/sVOYN5dIAl3MUtaqDh6jm1ZSZ8aja9WsExW0rE
 nRsg==
X-Gm-Message-State: AB4q+uEpxBP7P7a/fHJ1Ti3TPk5l4HDNrJmwIItRzPDHUTalJSoaLR/8
 84wQw8fKxC26eKdkuCTrLqVawLQt8a+iLjdmAESTahC20Fx14KL0dn8TsddYAw==
X-Gm-Gg: AZFdTZfuBnBeSIq/ZngO+Vb0U+KEzAZE6SMVEOCuLPrJfjmUCtU+WmtR5gxX3AFyjwZ
 JBjDRZLPHzi+I5P0XfJ5MVZQIWPombSUNbEAaSUJrD2v15IWMVgY74SYEfKkS0LE8/7oMk4miTy
 KxYmxmnbO0hMTw/qU1/hUqeDC8gY2O2Kjp7KS8OrpuBTgaKefSY9VzMy2PsX1YJu2b/XousO0gf
 1klm9VNTzyTn2nzqiNwBzQUL18kFWgISnChJVF1YoetBBdqQuHL6Qcwxuo/DG4XKIp9eOn2LpTY
 rHqQq1gxtrsw5MlECUYya7rluffwZSGATnw2c17F37WvPDEL6X0PXeyspyvq+2H7dI5xib1+NYG
 tXz5ZbGeYp/2sfoumag1GA59yq+nh/1ZALKxF0uajES9zEUJdGeip+EAm+HCfcyY9eoc5bsiGuI
 Ty0RmzBr7XrANqg1EjPQkmqD9zqxxGnEvh6+d7D8fnjcchjSOzbe3RDxZlOjWDgab8H2d1GB7bq
 KOcztEz+zLAKX0cRo5JpjikyF7qfuL4MTH70gy1OAB9p8NhAfjRjDFSDvpKYYciLCR3zIRGrQxq
 pL2AnvSOA6GEkXYaR6iMMYPyZlG4aTFs+Y9xVoLJZcFxW03l0Ln8kWgP4oZ7mHg4mbxh004tvCG
 7CEorW9m7o7JGIbwIfR1zGSzkmHNEs05Plug8AJ4LyA20g0umy4M=
X-Received: by 2002:a17:907:60d2:b0:c59:a638:7767 with SMTP id
 a640c23a62f3a-c59ea8114femr1782481066b.21.1798848136775; 
 Fri, 01 Jan 2027 16:02:16 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a7739e0sm1201304566b.86.2027.01.01.16.02.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 16:02:16 -0800 (PST)
To: buildroot@buildroot.org
Date: Sat,  2 Jan 2027 01:02:15 +0100
Message-Id: <20270102000215.3022597-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <azgxE4IEEQzB5ya8@windsurf>
References: <azgxE4IEEQzB5ya8@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/{amazon-ecr-credential-helper,
 crucible, docker-credential-acr-env,
 docker-credential-gcr}: drop NPTL dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: "Yann E . MORIN" <yann.morin@orange.com>,
 Fabio Estevam <festevam@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On Sat, Jan 2, 2027 at 12:05 AM Thomas Petazzoni
<thomas.petazzoni@bootlin.com> wrote:
>
> Sorry, but I'm confused now. All those packages do not have a
> dependency on BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS, so they
> will again start failing to build with your proposed change, no?

No. CGO_ENABLED isn't per package. go.mk sets it globally for all
Go packages, in HOST_GO_TARGET_ENV:

  ifeq ($(BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS),y)
  HOST_GO_CGO_ENABLED = 1
  else
  HOST_GO_CGO_ENABLED = 0
  endif

The "depends on ..._CGO_LINKING_SUPPORTS" is only needed by packages
that must have cgo. Packages without it are built with cgo when it's
available, and without it otherwise.

Before 814e389e45 ("package/go: cgo linking needs NPTL"),
CGO_LINKING_SUPPORTS was y on linuxthreads. So these four pure-Go
packages were built with CGO_ENABLED=1, which compiles runtime/cgo and
hits the pthread_getattr_np() error. That's what the four autobuilder
failures show, and why the NPTL dependencies were added.

Now CGO_LINKING_SUPPORTS is n on linuxthreads, so they get
CGO_ENABLED=0 and runtime/cgo isn't built at all. I built all four on
i686 uClibc-ng with linuxthreads with this patch: all pass, with
CGO_ENABLED=0 in the build log and static binaries.

Regards,
Yegor

(Drafted with Claude, reviewed and sent by me.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
