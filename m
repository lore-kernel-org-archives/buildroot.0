Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE372606A31F
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 11:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GlEeTqM4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKWqXuaA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D41B406E2;
	Sat,  2 Jan 2027 11:23:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nQrpeDQ3rEpZ; Sat,  2 Jan 2027 11:23:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B1FFF40422
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798889023;
	b=PExJa/BLSt04WgWMahRyrZQOL3GkPvCdgn0pg7VZsSqvBAgho/+zZ2rJAJ5mgQZTs+9l
	 fK3q9GsrLT2xq1krSdiz6+zwUfENHqUl1NhgIrucTmEF1+MDCLknB0SubASuVLlU766BV
	 kbU0n48cf1gTc3v0rU+xrRm0PYJXrDfn2IBy4MK5gnr6BZ/zjOHCmhBCj43X9ruS6atTX
	 RlnX2kzwAEWElJj41iP3vsXxHYKHRTt05aHb4hIKwQtGm4hvI1sVceSNRxUGSgx/LezO6
	 goWvhHBzD3bWn+Wgt1Y5TaBy0OIJmt5RpQNIaoHr79oCZFS0JqctvkbWbbR6eyQQ2RQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798889023;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=qFn3dXxvOk3wt4wRWSxiXtgaRG3XmsPuuZmyySlKnEs=;
	b=SJzAAME5UqnvFKN2T5+ZdqMJFjtxK5pwDS7BBkE55OekttEXcEMZvkh/HYsoAF3Q6bym
	 N/rqaXXmyoeQVX4g+aGM2PDqgDBJiOAXzflYX+nj/7cDG3LQK6od2e3yA0RpUr9wqMMXr
	 ghy59xw6Bj+gX4WIzs6NxkRetu+Cp+XZDVXkTdeOgjIhMGIwdXkVdEB1NisgfvykQRtv3
	 UG9oF2DCyzrNiajwnKk7GXdicVNytV5vOkhJPdniJPzcuvgF70zkKknJ039OdKgdTNmkm
	 hvwlcaQY7UBFyPqRmFm+nvohneDKcQhhOjC4fH33UkxJVaHPE9bFep3AjsAKjtBQocA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798889023;
	bh=qFn3dXxvOk3wt4wRWSxiXtgaRG3XmsPuuZmyySlKnEs=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GlEeTqM42xTrF9YESUzeQ3Z9pZWbVvGug45rDgLJY27omD9SiRUs+CBqotaslb2KA
	 ieGSknr5q0u5ypYj/pZyFDGHSALqjTkVoV4iQv29cizJJzg+w8TtTmE7HgDDkEZuHY
	 EQ/PasuL26TfN8HAEDYWnhm6j+g18oY+5j9x6WCTH2OzBwF0kfVj+zF4FWMIEe1XnQ
	 YCJM8PWyfHsjWm8NqZZY9pYdkYCYSe9O5+ZkndJFBXYpvxcvegXzxXU8RJUix51RZh
	 9xPaWVNVIJLRM2aIla+7Rb8OMteEjTPf/UNRWleTEPaBkYmW97pautYW6wzx+OIbK1
	 tz+nNykdkoVFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1FFF40422;
	Sat,  2 Jan 2027 11:23:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E6CB106
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 11:23:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8FFAE400E6
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 11:23:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kbbmpOdDytG6 for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 11:23:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9497240073
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=gle8098mail@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DKWqXuaA
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9497240073
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 11:23:39 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso65505365e9.0
 for <buildroot@buildroot.org>; Sat, 02 Jan 2027 03:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798889018; x=1799493818; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RbNnRDDWIhlrKwK5/dt6cPGQZNCDE/8zksB32Zs/aLo=;
 b=DKWqXuaAmxrSxusMjSy2MAWQuBHSOSaCmfqAp6TTEu8vlIpw8HOGcpsyVG+W9+wGMY
 ltIaWeIcXSyrOVuxll2hSX2kbV2b5SwPAfa5DMb0MQwOn+t/2UIMoG5t+QGze8JSNtCm
 l9QNmQ5QI0oxMgBF/MoNA5Y5HM4fdD7twxtrnfAwnXLj5Hebz7saOLCjJ1rYBy9rxaWT
 +WvMVzJmDo4NqZ4oWrEunQhYYc/0AZMOmLatp4QMt3AEShBJeezWFhJlFLRSsWKz/qlV
 F4Sf4IlSFndlVrSdTQsGINtKjuggIicKqraN2iRkYZnSuB1eYZZZLkjHnKmER+Pa+UG3
 HNag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798889018; x=1799493818;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=RbNnRDDWIhlrKwK5/dt6cPGQZNCDE/8zksB32Zs/aLo=;
 b=lLNJG6ddIHpszxdVYB4BE7eX4KPcLS/34yhkjgbPEJqTe8BDPr/J2O3Cv5hTjb7E3I
 LYvYeK7C9O5dC9S2y3JcJs2ZUN2taI0KZcClsW8vDBi5+uqAblxGm+ff6frpeGaMH6BS
 0MC+/fX62OWn/z9bdt3lO/DuQ81V8Cv/MAZWq/GpU1NbOOetj4sm3VIAnkI4DoFd/PY3
 UB3OWnTpGD8EURAxGtm0swIGfw/mSKEN8fRztWwMsxwqyYGbdi0Te1OaBs0iejKhM5TA
 nu/WYF2XmltXZdYczoGNs8AUNGunI9PESdiz3rZ0E80VK+RDjJvq/3Xwybo/2V1WK+H3
 fNLA==
X-Gm-Message-State: AB4q+uE6s7eqxabOl3p4we3Y/lqZ/8A+XnZIcpsKVWzSh7wE82g9d6E6
 UFRsymJ9rpljZP63JweUJ2hlTcufP5ZbtBBgiEDGNxMFg3jfozSy9vRuGrcjihfYwnkNO8fNNiG
 n+8XTUc0EpAmZo3f+IjfWTQrv6iRbCX0=
X-Gm-Gg: AZFdTZcTDPI59WDIPZLuuGBdhl3RJP5oadf44Doog80wcwP8cDzBB8xj1sECaGt7nBR
 TrM4Zosqi8/pxhuLSruQRyQrfJd3qYqxxeyrmUmVrtpggTdkCFT7tY1aQnvVX86xYdr+/zjJngr
 hMkvoarbwTHYFrwNARSEa2NV0fnPRh+PV7fPpgN6+MXjjXZr8Jf5yADD/u89dH0hmzv7N8fsxeY
 MhbXH4z6bIH2WMTVaJXoy5IbzE47wCYjXazcrQMA3EEFu0xA68l2B99Z777tvXOWjgGL/lIJk7G
 oGxxl6eR3wsiNhX44meET90ooVUiiXQ0g8dILGaDOrPqHylk8auuOTb3aDDS27If60VJAFz+AXE
 FD18/SB89s1rz1z6SkHA4r/I0jN9BEY16osPhHvwfLG6rR5Atajhq0bpiwzezYDSjwgGEu0qoKp
 TdeFkAhQV8v/BNImnz4PKd1CP0X12O4u3QfOw7Mw==
X-Received: by 2002:a05:600c:a0b:b0:4bd:cdfe:375f with SMTP id
 5b1f17b1804b1-4bdcf8b1b59mr527781655e9.21.1798889017947; Sat, 02 Jan 2027
 03:23:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116141523.64979-1-gle8098mail@gmail.com>
 <azgSDiLPCCU8q_Fl@windsurf>
In-Reply-To: <azgSDiLPCCU8q_Fl@windsurf>
From: =?UTF-8?B?0JPQu9C10LEg0KHRgtC10L/QsNC90L7Qsg==?= <gle8098mail@gmail.com>
Date: Sat, 2 Jan 2027 14:23:26 +0300
X-Gm-Features: Aa3M54pAIXmbreZjdGcpi-7n1Bd9xnqK4ikwAGnrPpOsU_RfuoxH9gGkoGWLWb8
Message-ID: <CAOjPKujNJy7jo2T718t0iJL0ameRkj0gZ2iAydMk47L=F2ozEw@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Eric Le Bihan <eric.le.bihan.dev@free.fr>
Subject: Re: [Buildroot] [PATCH 1/1] package/jemalloc: add option to enable
 heap profiling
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 1, 2027 at 08:57:43PM +0000, Thomas Petazzoni
<thomas.petazzoni@bootlin.com>:
> So instead, I reverted back to the simple solution of testing
> BR2_PACKAGE_LIBUNWIND=y.
>
> Thanks for your contribution!

Hi Thomas,

Checking for libunwind in the makefile is more straightforward,
and I doubt users would need to explicitly disable it.

Thank you both for reviewing and testing. Happy new year!

Gleb Stepanov
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
