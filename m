Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C8F606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CdN9a6SN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0EEA60B6D;
	Thu, 24 Dec 2026 10:58:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UvJxgKHsB4N2; Thu, 24 Dec 2026 10:58:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F1FEB60BBC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109929;
	b=jrjfLGgCYTXZ6myLqTphkB9p5Wm+hJd/gNqnQ1orl8DUgyQ5orGlUYIfiQk+2dn5RFBW
	 1ahJ4gPE/2vFYFJ2hgYLLiWEseUj3JTm+8UGcC5y29+hz2owaUYUyQ5+kzjKbX9wQr3cv
	 /4AKtKRCvU2bNNxJhPiddTebS8v+Ecb45gnRltcSGzP+gi6o4iXkEDnW9t2gcZe53RkqE
	 UBuiXhQnHWmTOmA7l1gvD2H3a9HEQN3bMbyVWXrULSpWduOhR2NgAz3g38VYX2V97zrCs
	 9U+1y8cV6NdSdnhur7EytP5KqWh6tBjojEvsFBjGRhmlCfs3HDWzhns71JHXkCJkYyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109929;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nSAoFKRCfRv2Bgr/uypZfPavzesNS3MeYQR4T1t/9D4=;
	b=J2vQ2XzNcR0OcJl3MRbuiy561esgZdrKFI1DvOvBqmGTQLdjSsTD4qgEHPwQ4FvYRl0j
	 1YufJh0FAf60CTnXrBtvP0B8xrym2/zFlmoqz2SjniLAC2OsfTwk5j0mmUzkjuwEnOSjQ
	 eb4Fc+b0xs0YBgph3cVkDAqxx4Yw7LN9h1ECZwyiUzQOcAhqGq3/q7r3Z9rCN+Ap5YNr9
	 PIKOrO1a2GHnBqE3LiT6TK64S74TlXKRMPaAHLEHXm5Y8rpVi/WLmHupFHVOFmTFxRQpe
	 W5RePXasg7JEHZ9tr9kElvulvqVTtL075QMVW3doiuF1s6hPo6OzuqczACLL9LaU5bQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109929;
	bh=nSAoFKRCfRv2Bgr/uypZfPavzesNS3MeYQR4T1t/9D4=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CdN9a6SNbBOhoTsd9df32oi8KzLrq6IlUxCLwpQ8lR8iqzYzAaK/KE36WcnTI9rDO
	 Hv8ZFWVIYAyf7ENknTtblII8V1O6erZ0jnhN2Nv8zyDFkpVCvuscIW7Bfn+UAWGP2Y
	 RafX/t+vpQhY/SPEvoEHJDGVSPuUYaRpIYN6pcyEl457OZ1LCV5rxc1KUHiPNr+G7J
	 x58+ciEy25OF33Rl+tyqWTls98bxrb7sBe0aPdQu50i7BP056L1LnjatIfcePl62Ez
	 QkhqZzrB7brhHEf1+obg1E3cNUt6TsWxNzutiMhZ5iX9FdPnhiRycmBn7DEdYSpqse
	 esbVRqUWO6/ew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1FEB60BBC;
	Thu, 24 Dec 2026 10:58:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 875FBD3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7769F405B8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ChXotH7JGrQW for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4CEC74008B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4CEC74008B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:45 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so889835f8f.3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109923; x=1798714723;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wFXHBreSHN/R0TKALhzT0GX6aYUneNFCPp3TLkApqMo=;
 b=Z8ykH+DLsqOj3RhbpZYV1zQjfNRHxt98QD28LhKIhGWEEvg9xZe6jTMonCiBGaYl9F
 Ge3ngIk026o8Rm3Atl6G+Igma/edDWBcpd28Rr2aJE+xgnAEpAEU/RLrvMIA7kRuV1WD
 KPQD2RLCTAMiry35u3jIamm0lxAcS9PvUD7/KnGjZrPbrL+x2OxhkeEKkeTvwLRISIdx
 fz4Lt99i5plk9zX6OeCb7gt3oNVBQIKuADuQOwNUzS1zW68ySWD05kbqvICXW80s1hh9
 HY+WQHUIx3erNF8l4OGs0YyqDClRPiXPIZoteISKwszzZkOGj8x0LxA8V0dIsLkQsI3Z
 /HcA==
X-Gm-Message-State: AB4q+uEUMRhrteDczlNPJzTg+2ox1F9n57+coKuFD76SPW5aaLyKR8TC
 +wI1mzQ32iAXoY+zCuhTyeLknVm5lZ7n0+8pUA/PB6L/sRgo59fkBK91hwMt54/0aLt8q5RqEkS
 B2VrhhZc=
X-Gm-Gg: AZFdTZeCbajx4Pm8saKAF+9WnT5Bxvl8ryKfN3PE0A+6nc74oAOkOICpkmv+w2Yf1DQ
 bhKEbCpHNUMDZv+nAMqkDq0Nm7bw+F14qqhhoA+IMKI9YJlFKFlH+6+Yzqub5vZN9su0FWD5fJl
 BcSRFPYxvZiOxLSy2vtzvPlOPkfdI1Kp42bAXs0paSQNkbdD5zuGwFNSnPc10lif2EGe4F816E3
 sSwlNjtll4ajfIK1bxSdMNjGJDXl8EU1dXTyyF3GVUiuDlnHOLqOjIZTyYg+5U4hpAvdqjlgBE3
 VnNiu8Uy3Sqxq2h3c/mlrQ10K7NUJ9bwIUzwGc+lq6AgCxTwm+6oU6KAqfeN87Vwd1guVsYlgss
 WuCjBOjKVP8gb5T+LtNLiyWgpjKk2d3Q03W/Vdf6H7ZCwYsud505pnk0wHf7H7RG6HK7PiiA+Er
 2lBrwI7eAiYqb3t1yWLzv6+7yyc4q0CvZATCglnSgzfzSerguw5hrI8enp9XF3aQ/6H/ALEzxNW
 Q9diyFYAx44Wm9CPPgsuMNjiecLHzO+0DwAN7+U5oQbCJJ+/JhGDD7WsoQ9ocZyaPOv1q0X7If7
 gmok+9rmstWmvn4G0bxhHZSi5zdxBwjBbxmNf5SIL5AR3wmhF4ay
X-Received: by 2002:adf:e005:0:10b0:4f1:37a7:7d54 with SMTP id
 ffacd0b85a97d-4f137a77e04mr9762319f8f.5.1798109923403; 
 Thu, 24 Dec 2026 02:58:43 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef1efc1999sm39216312f8f.53.2026.12.24.02.58.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:43 -0800 (PST)
To: buildroot@buildroot.org,
	Michael Nosthoff <buildroot@heine.tech>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:40 +0100
Message-ID: <20261224105842.688751-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215155757.737658-1-buildroot@heine.tech>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/6] package/boost: drop Timer dependency on
 Chrono
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Since Boost 1.83.0 Timer dropped its dependency on Chrono.
> See:
> https://www.boost.org/releases/1.83.0/
> 
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>

Applied to 2025.02.x, 2026.11.x. Thanks

> ---
>  package/boost/Config.in | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/package/boost/Config.in b/package/boost/Config.in
> index 55de357beb..e3ff965253 100644
> --- a/package/boost/Config.in
> +++ b/package/boost/Config.in
> @@ -364,7 +364,6 @@ comment "boost-thread needs a toolchain not affected by GCC bug 64735"
>  
>  config BR2_PACKAGE_BOOST_TIMER
>  	bool "boost-timer"
> -	select BR2_PACKAGE_BOOST_CHRONO
>  	help
>  	  Event timer, progress timer, and progress display classes.
>  
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
