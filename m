Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92181606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 10:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dMeOX46Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uluRKst9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 66E0A80C36;
	Tue, 29 Dec 2026 10:38:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ab8QjA-FXgXc; Tue, 29 Dec 2026 10:38:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A445A80BD3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798540680;
	b=b3WBK+VKM/Z6iuncB1HYvzj782jDxohAQ7LRLxLYSUwUUOjNIfeE6Ur/i6s9GutL6o6E
	 o2dfVcTmOEvt1LT4bqlWsaBFr7clKVx/hNy68g6wxWAEHVucoexyUCRERXlj5jBO5XIwn
	 XpWLorUYPLZAdsrobmz9MidibOw7pq0oYiSbHtbYoUoD3qN/tjnNwAzr1FYa9hoEEDQAT
	 PkVqVeznPmMAfIkHbcCLLQPhWpOdHVGXK4bT1qUiDC14zj89LLMApy3Jj3d8vWzCltKTi
	 SzGm5itQRz5EZlRAq83SJnEV3vosMDpBXN8rCD+KiKzz9EMEGjTdBMyW41peMSU0MMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798540680;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=y9lunSl6EM2w/Rfxgcp+sWbfOLPJ8mYZiQ1EZCv9CiI=;
	b=ckQK5z5cg2UgPP/OIGvR2EnZCWL46b6Cg4zPh8HxoLKM86fcRlvbclVQ1+0y+8Z2HJq2
	 7EHz9BWx9feXuUNfv7qE13sfwKl/Rsmp6lFDncb/tMKKj3gVuPit4xatqrZiDz/3sXOLr
	 vuNfds7VsBh0SRxITX5zFMcTUOIJGXMYXxWP5cIms2fOozdWGxDt1JxZGu6dL1yK4lHxD
	 CbNyaorDTSCMRP+EDs9caxB0EWDLfTouFrXduATOcZZABBI/CA9Ak9xA0F/ZX/S5OMcR/
	 /x7V2zcewDj6oFB3+78SF9mio9DzDd/HdTpz0HBRzlDmnu+gpD8xw/QWDE9YzFh0RkQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uluRKst9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798540680;
	bh=y9lunSl6EM2w/Rfxgcp+sWbfOLPJ8mYZiQ1EZCv9CiI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=dMeOX46Z7bynLKPDnuvtFtaLoiczp37DISFHVyZTpH/0CFdnaLgU7Wsaaa/KWNs1p
	 JmGYiyguXYw2adDlcV99IttXfromobtOmV+a7G760u5BIfdcWFU7thwfz38cS+tl19
	 IkY7IcXu2LPROjZJaWMEzOajfQ/ozq7zPiFlWLjVwSjfFBheKiB0nJ4kxRgRZLPBvP
	 dKO/I3wRnKuaU8TVTiBJyWbOlHAGeJnpp8WPOAm/3UQy9d92TDZmvNzKHpbA823j0R
	 2T/bmGaELgSRVroksQPIky3KC97QkPpqckrjvtceacUZh7sf5Kwiu3i3vada0Ta+6V
	 TtrTwnI5xuuQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A445A80BD3;
	Tue, 29 Dec 2026 10:38:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C74D649E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:37:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AD26680BD3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:37:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CQVZpzTs51oZ for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 10:37:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CACAF80BB0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=uluRKst9
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CACAF80BB0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:37:58 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4f16f23042fso762858f8f.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 02:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798540676; x=1799145476; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jXUvaKSZ9/5zqb11T2ChyB2SouShChvf6xeyRtRwAcE=;
 b=uluRKst9WRUgGLgc2F830OI2hmzeXRKY6jCcZ/Ou6fefrC3epGeVPKAO+sjX6PHcif
 GM2m81jPX4FdLjr2YRzdRWnO3ARLwQm6rKlhQGVlG8n4OZZ47WZI85/UW2qtZQu+IPTe
 F1qojM8/0tE9ceq/fksrbLHnJUafp1qHeaOxn1N54QVMi4hupCs7EuDeD0lTp8uGTZa5
 /RnohLf9jbhgpJ/d/VWAlFf5dIMj6/U145iEFCc6VqOhaIT7PP9vBssdiubTwdyni2qB
 1/U9N7so80ZPDaE4c5RZZnz/b4dEpKFzcfmG3z92WxfaxXN3Yf3fiA2T6X7OENKyalqP
 YUtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798540676; x=1799145476;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jXUvaKSZ9/5zqb11T2ChyB2SouShChvf6xeyRtRwAcE=;
 b=gsexWW/f9it1lQh5R37iec7jgbx7F4Odso+43rih1qPXf5U6323QoSAl9Ayc9hqVsS
 x38ftwCe7VvNBXdllBhQXKWW50qJ8Y/rGRUcAKkNYX5ZlkMqir0O58HqE4xA+YnYaE5P
 8SlvzUm9RRQTULKOpOITdpBm5GuniTyCzORE/fJtvvwjTvEZQMsrgEfxMcI2WjSC6MNV
 klImNxJ7gjIz7aJVMzIp/7b21vYV0cLgbHqY3cqN3bMxKTrFLwVrMqCz6DtvGEdjDSPW
 PfCBj7Jilr6UP8afUs9eGFEKeLIIiyFTh1CNU496Vpt1u8nW+XEfdBgFfZdoWI8LVjh+
 qenA==
X-Gm-Message-State: AB4q+uGMWWXhqC94ne20cgbyUHzhohATwFMBITnrysc5aj0gwwdVA+dq
 mZ2SjeIi2cP5Z0U//qTnkHsgyZSFAcStTYBYKxDE3tmdqc8cHSn9b1Di
X-Gm-Gg: AZFdTZeLNtVMoHHT2Qh+4QsYiujdtsHkE4ExWhFHYyJHgDa+kvNlFklkVMoBi/R8mLP
 Rrv68EjhP+U7Y20Ct65WbquzDS/B5vHFd4g9ENe75Ol1ZBI9khuQNa/qbiBWFrMtGF43x5CRwKF
 QDfPZtbzmZLuRa/489NajhOmTivlFv53pWCJgXYM6Fa2StdiHRu1gQUpZ5IkkPRmd7fOkzeGr85
 +iTCzWupk6dEdko6VuRzY8GO+sq8F3G7WhKR5qL/cCeO40a4+cV1fUjWTyOAGfKbVWQYMSeM1xi
 i/Bhqblh2bVLxPXeftbiDiiQB8y8T2NI660nCALwYGhsMXTSsgwOAUJ+AFgV9NEiHxdxwSjVvkW
 6xK/IWnLzsVPiU8vc9+9m5BxgPeYs6cq8ZXNLbIiXLIh4Fym7Zs79a40hxK+wTLoSvNJ00qmHfp
 hZuNAghJYxxAWEqDwxvl4BT7bWOiHJPu+8pmU7i2tdSo2Wdr/feiqRMv3+lo2TMuOOlFf0wr9L/
 ryMahyH5vTDZN0shiH91jT/+MOoqCB7f8uF6pruc+WYcSHSGYxn1yNMEXMYQnHxamBbAlbC5E8k
 YvOwJjTauZMVWQc5IPazGsnTZc1b8MNwUaIcQbT54m6ohZLQxq0Q+RXIeZfRf3Q6uNF1QxPk
X-Received: by 2002:a05:6000:4283:b0:4f1:384a:aea5 with SMTP id
 ffacd0b85a97d-4f1384ab018mr31001729f8f.31.1798540676312; 
 Tue, 29 Dec 2026 02:37:56 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm47590518f8f.33.2026.12.29.02.37.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 02:37:55 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Tue, 29 Dec 2026 11:37:54 +0100
Message-ID: <20261229103754.2435245-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <azOBPeOL-cHlSzCA@windsurf>
References: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-2-angelo.compagnucci@gmail.com>
 <azOBPeOL-cHlSzCA@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v7 1/5] package/python-shiboken6: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Dylan Bespalko <dylan.bespalko@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>, buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29/12/26 10:49, Thomas Petazzoni wrote:
> So the target part of Shiboken6 is not related to Qt per-se (i.e it's
> not the Qt Python bindings), but it's some Python code that any Python
> binding generated by Shiboken6 will need?

Yes, exactly. It's a small C++ library plus a Python module, and all the
generated bindings need them at run time. The Qt bindings are only in
PySide6.

>> +PYTHON_SHIBOKEN6_CPE_ID_VENDOR = qt
>> +PYTHON_SHIBOKEN6_CPE_ID_PRODUCT = shiboken
>
> How do you know these CPE identifiers are valid?

They aren't, I checked and NVD doesn't have them. I'll remove them.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
