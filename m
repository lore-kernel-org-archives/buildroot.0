Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677D6606A31D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 13:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=tAmJhskg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2mUYSin
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3CB5760E79;
	Wed, 16 Dec 2026 13:11:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rvwqhl0dEwTh; Wed, 16 Dec 2026 13:11:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5AB75608BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797426677;
	b=Javg3ea5JirpSsatrlj3IP8ebY6ppNUx4m+UOPL29JmLIg/cY6PKWs5WYDm5KEra+Bh6
	 fRhAoKhVS386pn8aMevoiNJXGJ3gVAnM9K8nW1eN4DpQ0sVI60o8EjYUH6BoQFSVNbDXS
	 mX0MXtlPYGAeibO24qGEqWtWKXf0rtrhbdCgTO//RmyGNMYrmrQjWtKP0PlNWrVYJVo9U
	 wYjwv2u9casU/LOVazxdHS5kjY6er5zKN7k24sBqtflkJWmhy8yhNyEVA8oY0THgHFxzP
	 p7j6pE+IJtkhdZtMhs4XvRBf9Nn6tlNkvVVxCTsUQr/BPY53Q0PdAGBmW8h0zWZhlMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797426677;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1DZTFGXrCsWBtYq2B55j7x3MrD0k/dtfpRnEPsEmcck=;
	b=HDwYFQSCt3S017+NT1vb3gc5bKA20aTH6W6GbCYLfl+nRWkB9en+r81KCHCgznsCgw0q
	 X3ldkzfvwlv93Kjcw6FLQ2/7DIc+ytBHw4AquqFC+zcuYEBvSK17WY7G6DXOb9SEgBvHX
	 ESgpJO1HvX3mLDql6M7eDaARoXMo/ggE2UFVGhsmKvJYLWKURZC7dW+MLSyRY57RQtbSK
	 ouXIakknlmKUzKdJBAZMaoTIHaKonJLr6VDYBJ/HT8yJ/jvKcQzQ2efF5wQFnjL1T75A4
	 ozL+wFnnbhKEL1+VBHXLfXFi6ll/nCAHCHvuWKhY8bPhMzVKNiu3TTYZ/CLJUnwgL4w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797426677;
	bh=1DZTFGXrCsWBtYq2B55j7x3MrD0k/dtfpRnEPsEmcck=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tAmJhskgEIz5rGDvCEurcolCXxyU/zT4vDI/pkbd3UfwCeAT1l++K3ZAKiphCvw5F
	 yyojWIzUyeq9gM85rAEBja2PysZTRB9HhqhDyX7wtYgW37ByZC6ZdGv4combLZY45s
	 2E2auLlzyi8zJeYNaNdefSVXYZ0UVokOqFxFJVmskBzB04iKKiGXxTkUvyvuJAbVcF
	 2b5SBmFF46YLhgt7AI4wGGKeu9p/i170OgZeVIhtn7Av9ifvoCXxIyniwPSXBybo0A
	 t9QFvEoKY6wS+06bxl0s6wrp7IaCF6e1QTsrN84JOUqQ1xMyUWpH43TiwVQ2WYzdYJ
	 2/31Z8CX3OZ9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5AB75608BB;
	Wed, 16 Dec 2026 13:11:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B7977372
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:11:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9DE19405CC
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:11:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ld-k5j43nMsF for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 13:11:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8849D4008E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=e2mUYSin
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8849D4008E
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:11:13 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso1462899f8f.2
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 05:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797426672; x=1798031472; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=B4fxpVFyAUJkfljKq8YQotBBEbKb0fH6Te60TWetZnA=;
 b=e2mUYSinc10ibvqIqcHArCTkCMLhQtPMLHk4kXvFn028agUL8BElCqsv78GhdQZCLw
 vp8UjtZ8CFZm/9yWsobjwsioKdfVwn0dXTvRwEP0Cl0FxvjPrRgCGX73u2o9bHR9ZsBh
 RG8w0rW+jkODqdfoY2LM6wjoJmFdenucVNXogQe4Bbp/7TBSIf0B4u7JNZCRdmYTs4Zx
 akTPaAJ2SBuUxxnQt3Uu8V1d5HTrCKEMVOtQqg/Xb8PPR1FLMjVH+MPIz3tIvIQOFFYd
 bA68Ky2z7ILjhT3Wefsi65o/H7LXJ1Hp3GniLGsWFK69Cew2ZBCkbq8hSk8KdTHSC20v
 bgHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797426672; x=1798031472;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=B4fxpVFyAUJkfljKq8YQotBBEbKb0fH6Te60TWetZnA=;
 b=B4lVEeCaZnqhi1vAW9iEEovDbppRzUB6Ue+WWajt971/p/oYKWhVvtu4BhClH6RQTc
 Mm6gqLklSXNYhU6QICwjw9IG8U2q1/jwMRd4VzzqgUkArTvy6TEFbcDEP/696XjIXAQf
 C3n687tJjd5KLr2FL3uzMDIwu2i+Z7M/FXIB7Ep2Qzmp/nqzlIPfdmGn8JOHfZueghWo
 o9hP9JQORE08SOaCypLYKHuQ3wiwfFcnZMO53ZzP0o7IUHtsHsTilobNEVysjoDHFxIW
 E7vENkEXiF2QjocDDO5bjaPTXz9Ad2v7c1JWDgn20ranetWgk5BXdG5QE3bocksu3kj6
 redg==
X-Gm-Message-State: AB4q+uGuiLw5LFx+t6JNwI/jzblkp2zvdt05G1bY19ZSlUytcxYfKXfs
 wKpskyJVZKopFGn6ag3fwd2NeNQpnyebAhnLHUw1bZ5NxmpdXwSu/j5BZkt/Js+6
X-Gm-Gg: AZFdTZfCWzNzz+oi0QOobsMrPlkeFqear7zHz5Kdpt0s2lutkll05kCit2o/24Xnec8
 hzJLMCO7FrCVHMnZSzOxV4gfFMTrflYKoSscT4eKVsPaiP3/PLWwr7atC1GuSgZIbA5BWyr7HQ2
 L/2Do6/aw3plzgYmyU11VDdMLVRv1b30DwpRJkFwJWMnPcZujCmqWXYO25n9GEMZjPVn97w/j8u
 pehwl2IJ9o0qZL8eYEdBVoG6DpFLos+CP1FoIcI8cJvUIoFI7pcLKKMZdmrU6pOdS88yoNeGr+h
 DKqccd0hLWHQHUID0UGgF3ApbK2AhDA8MWNnkqiiStJ66xzOg2TpiH9CCeQ3CSovVbBcgaRR2EK
 VnPWfoXTp/c/7CQdwFkildUdiDK3x6ZkDT4Scq3NAy65YbuPoXejeLWCyulKUpQ4aPFbGveD96W
 Om5e1jy/4rgWIx0vS+8bmim6O3hcSGdKy4GUhKDBXg5GFw23jDexs9B6QDcWzShv3lF3QFKnnW/
 VtbFkxQGH73aIdzx6FpOras/A2rYvbMbtkI+4CsCJ2y3IRLFSAitGYeQWKCfbkX+yT6s+o3Iu1n
 m2xBSeNgCruLirSddB4o0IySxSLyLPAT7XYGEOuuDwQTottCVeUfvKwdOEyEDc+207rBKEp8Ig=
 =
X-Received: by 2002:a05:6000:2c05:b0:4aa:874c:a1c7 with SMTP id
 ffacd0b85a97d-4ea801f2da5mr4382823f8f.43.1797426672090; 
 Wed, 16 Dec 2026 05:11:12 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e7a7sm5787885f8f.17.2026.12.16.05.11.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:11:11 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Baruch Siach <baruch@tkos.co.il>
Cc: buildroot@buildroot.org, Etienne Carriere <etienne.carriere@foss.st.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>
Date: Wed, 16 Dec 2026 14:11:10 +0100
Message-ID: <20261216131110.2204712-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <875wwtzazs.fsf@tarshish>
References: <20261216112456.1333587-1-angelo.compagnucci@gmail.com>
 <20261216112456.1333587-6-angelo.compagnucci@gmail.com>
 <875wwtzazs.fsf@tarshish>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 5/5] package/cryptsetup: enable the kernel
 options it needs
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Baruch,

On Wed, Dec 16 2026, Baruch Siach wrote:
> Kernel crypto maintainers consider AF_ALG insecure and deprecated.
>
>   https://docs.kernel.org/crypto/userspace-if.html
>
> See also cryptsetup 2.8.7 release notes mention of AF_ALG deprecation.
>
>   https://gitlab.com/cryptsetup/cryptsetup/-/blob/main/docs/v2.8.7-ReleaseNotes

Right, thanks: enabling AF_ALG from Buildroot is the wrong fix.

The real problem is the kernel crypto backend. Buildroot uses it when
no crypto library is enabled, and it works only through AF_ALG. So
cryptsetup already fails on a kernel without AF_ALG, and since Linux
7.3 AF_ALG is limited by default.

In v2 this patch becomes two:

- package/cryptsetup: drop the kernel crypto backend
  It selects OpenSSL when no other supported crypto library is
  enabled.

- package/cryptsetup: enable dm-crypt in the kernel
  Only MD, BLK_DEV_DM and DM_CRYPT, no AF_ALG.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
