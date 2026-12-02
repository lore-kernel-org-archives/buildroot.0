Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDE7606A31A
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 12:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Dala/tOv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bH7vUwwj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE66180E18;
	Wed,  2 Dec 2026 12:25:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K8DP2TJliWDh; Wed,  2 Dec 2026 12:25:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E9EC980E08
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796214304;
	b=QD4kbpK8exGaNi9xp4HgcfQg6Smk51rfi5TxVTnAwuBk8NaBzFo5xl/NYNCF/thYhJ2Q
	 TUwpHFpQNcl/eLjJ2DzYuPFihckGnRvpR786zFmrdxGXQ4YYpV+UE3nHWGMomTsXgQRlT
	 qxfaZPdjN32ystB+Ok1l+kPehbdLOL5J5d2v3wqdHLcFQeTBKBeMm2d9IeWC4gDF4q0DA
	 XejAhBni7CpHJ9zdf7T0tNXqql6/uSAMKZIpSQzaVwC1oOz/kfw6NZ0Xoqn0no9Au0Wkd
	 KSI1gwsfO6BHHdYpMEW6Y8IoL2y/s5qJc5b0HK5kggz4/0nX7ehPDerzaA5Gu2vGPjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796214304;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nbTfDmOFjAM+2zgYDBn88E9LAAMeVSkQ2qwwo6VXggg=;
	b=WOlEzT5PYKIhn7IyqJSVP3cuUPv5fyr+b9cfkNRZhCJdNebO8yXbYiCt2tKoNCoOBKdi
	 UKylBwb2I2zLoK+Nnk6fsp5U9mhmITxG18dJ+O6oTYZqi9UnpeVYXss/xX7rUbGi/HfHB
	 d1JWgyw9eVgBYYa1sX6skdsgIv/K7CY6nbSkRXu5rGKVgoSZhh9lxknBmY1EP7qr4LJHv
	 HLGKOgEhRc7nXoC7/V+wJOOi5YUkuHjfXRrh4ng09tzcgLc1xkIO9LlRdL8vduj+Jt/KR
	 TX86OgnVlwSJX82vLPAU6TWKsI+9DmsriJGVsDLMqSZysqsc+rqPZNSZlP3YjapSVcA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bH7vUwwj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796214304;
	bh=nbTfDmOFjAM+2zgYDBn88E9LAAMeVSkQ2qwwo6VXggg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Dala/tOvLsGufiy8lWGByfKVJwwp46lYt8ZXqPNCcmgiWC+UY7nNBr12pxMuFufnq
	 3FAbLEYiEzut2pbqYt0Cr2dBk+3RomipmPoCnOncNluCVUmPRQSDRqBOONh61kacY5
	 oHZ/8NQDZ9wYHKGUQFLXkIzjXiTM01ynIlUN5y/DEGb87LjkBr81j6FZmMJwuZhrsI
	 +/MWgnDkTBI5XOSe40IyY7V7vZQzv19KZh/awOxCYORXz2g2LoMGU+qcT7rULZ93mQ
	 91d7RXyNb9buWva6jvwlShMTpoMiJcriC+GJYHcuDAlvDcM3qkuncwyD8T3uq/Qbdb
	 RfvcMNDqOrfTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E9EC980E08;
	Wed,  2 Dec 2026 12:25:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 708434C2
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 12:25:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6279E80E08
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 12:25:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1HF6fCIpdnPS for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 12:25:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5221180D8C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::232; helo=mail-lj1-x232.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bH7vUwwj
Received: from mail-lj1-x232.google.com (mail-lj1-x232.google.com
 [IPv6:2a00:1450:4864:20::232])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5221180D8C
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 12:25:00 +0000 (UTC)
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-3ae417eb235so111426561fa.3
 for <buildroot@buildroot.org>; Wed, 02 Dec 2026 04:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796214299; x=1796819099; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zH1WLbRpuc8oiqzwzoGcA+EfzolrX5XmIH6rE/4dJBc=;
 b=bH7vUwwjghL3bNWquS9pjbS3uhqqchddyZuxFl1BYE9QZKsdxmz8BWVMDWYCxVZvYy
 b1hyDRdFPEgZUVeAvbiwnAFGNGLY2heUJBTTqbk3P3b7DBgnYZID7Gga19xrLAToITO6
 vyp5duG0B1dc1hY+ZGvleWGVWKu5E8XOf9PEcJoI1Hb35pAkWnFmKuoVmFQ1FWEatfBs
 7z2mjwGKFqTE9R83AlBOmaOD2JTsuOt3j+/Iwq/jYmIVibwEEBLwnzQgbMi1I1u+OXvf
 MZCikHqjT6yxY/rMizYJHN3vtQpBL2JBMSjULy9hPyqcwikHCwVav5LZCg+9T/na6JTm
 C2NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796214299; x=1796819099;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zH1WLbRpuc8oiqzwzoGcA+EfzolrX5XmIH6rE/4dJBc=;
 b=NLdCrj0pq9klNX8hchbXU6pmHxScvKRiLyXclD0Vlo9shGk3OAfxVcMh46ryCXHHh/
 f01kz78zPT5Vv//Yo6wGLZgYT2aK/4lFgF3JlW1ykjVbYTeErt+7O/HFK89jPuYVAmkK
 Q+o7Kc+odwwXa4aFXRVb6nWLxm7CrgPbV+ayWy8pXuNxTZ0nPCx03oO+ycaBHTKRQTbW
 cmRE/mqChk5XRXaXm41sadd4+ccHARA3xljBNfhyQUUqPCBE92oS998/27gzdpl31IFL
 jBbLXvUlnfOhC74elMvLoa1tKKgksRq8I2c0ob8TRXwhdDU5PBxf0ODCfQHSmkv4wg9E
 Jvvw==
X-Gm-Message-State: APuU4Z9Ex1BsEor9kYrnrWWeeLugSpGcYp2Lu0KW+2bAdd6iq0+SIEaQ
 Psw1ecV0FsPZNQfdQ0WlBOR4CloAln8W8CJEtaDEDDdrxl+TLGS+38hu8SgRCg==
X-Gm-Gg: AZFdTZcav2N1JdE0TAx4eQnGNjzIaT00tmXQ6gTNlysZg0kOUZ18Nqy3mr/wxqCmYDN
 a2j67WdZvwUNehcToVl1idbABK8F5fLOAA0LaEPEVus1n0Q+2rjer0dd+X+8wF9cTa9rkptmkaV
 8rV5fp8BczTvXhWpQxoLafTdWDtxI3rr+V8BN8rDUfaEEKoR9MZCJBLCbc116+EqtNeDuZhdqWh
 CzmYi0leI+csnb7QE99zv9FzhmmwbVU1icjPJZ8Bd9hwiKY5bGogj6iqh7aWNiMK5BbOsES2h0c
 GUhvKxw1+o6LWC47e1/XFwfQVebqhAj6fRiB9No27WOaSZlSKZszp1Nr7vaKFzuGYoXRudyG8fL
 8WnbX21qP2AU+cFDmbDkE2hgk6LI3WDrgZaGhB0NxlWYSLhNEg3gEPMcCJ2QKhUtlJn0+DAirq2
 FlbiIxnBVvT+Ny/BqAXB7tTULyi3ljDu4RBASF/B5VxDhWOQ7s/ghs5BSs1rVI6mGUMWtbizafM
 rHBznLijFaQ408Kg2Jd6RI+syQwkJqmMWfi40Jfkfwklf9cmXEH0WlP5dG6i1VvPSDH5nUKJa3G
 v738V3NvW4HB6bVNYetGTp77hfsk8v+D05MNHgxnDZQ9NV0RT2IbQcGaig3IXuoU2gcL+VzaTIq
 LYyXHUbJ0P+5ocnoN8iAIv5qZ8dfmin3LclRLzgN2xiFwjUCAs6v67Nr6GhPS18GruyccnRYkJe
 6OdKm/ZasLk/jlIFeDKyVTS/XAt7tPBsCy9NbzSZEkvmGD/eE=
X-Received: by 2002:a05:6512:2314:b0:5c1:4bf0:6f8 with SMTP id
 2adb3069b0e04-5c1bc7bcc3bmr11973993e87.11.1796214298508; 
 Wed, 02 Dec 2026 04:24:58 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff8bc8sm9828901e87.20.2026.12.02.04.24.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:24:56 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Cc: Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Wed,  2 Dec 2026 13:24:53 +0100
Message-ID: <20261202122455.3887665-1-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 6/7] package/qt6: bump version to 6.12.1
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

Thanks for the review of the v3 series. The v5 series (the current
version, sent as [PATCH v5], 6 patches) addresses your points:

- The bump is now a security bump ("package/qt6: security bump version
  to 6.12.1"), listing the CVEs fixed after 6.11.3. Your initial CVE
  list was cross-checked against the Qt 6.12.0/6.12.1 release notes and
  completed to the full 23 CVEs (credit for the initial list is in the
  patch changelog).
- The qt6multimedia license metadata is already on master (commit
  934b4c7e7d), so the bump only changes the tarball hash there.
- Dropped the runtime-test patch from the series: your more
  comprehensive Qt6 runtime test covers it.

The current v5 series is on patchwork:
https://patchwork.buildroot.org/project/buildroot/list/?q=qt6

Best regards,
Roy
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
