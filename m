Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32947606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 10:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JljOj0JJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EUC/ONQP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0D864605AD;
	Tue, 29 Dec 2026 10:38:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IZdsfmxn2f9Z; Tue, 29 Dec 2026 10:38:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1CF92606BA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798540687;
	b=DUJPOEHbDZZjzfiYUD2duEoV72wxoDVt3/8BeyWob9mSXeJ1OCNROocEQrZAz8yhpR3h
	 Wfndr3Trr6+uT9rVHYaNFeJfN/dVB3kJZ555A4dgO84fJkKQR6+vV/Zb9h/HYY6rqHKcC
	 D6H5/Fh4utM45vJ83ab+ll0GF44N77VtCtcBvh2WJp6UBi1AQHhPQkdNvDV0lEVL6zQIy
	 eGi7/tiHMl2T6zCcImecOSk2t/kAa6ZVN1y76OvjgfaXWqwG5DjcPYms7PjCC1UtkYRH5
	 EKFF4P4K106MfaGpVWvli1NlG8GoeWkvZKIlau53tCE+O6BreB4uuNLWoL5VM+qNdng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798540687;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=b1G1nkM1Tzj0vrf/Fy9TZ6yWdQfmvITM/vl6B7U6gFI=;
	b=BK1S2btI+gTzNwHBWBCywmzI+UVfIY/SQjrZWERc9Y5NGXiE+4hq8nWCb/LhRt6Pl/54
	 JT1jW2NwSLRLk1XXaKBQWqgc+qHZ1nQ5bXzeDtRG7FlbeEetWa/3BpSgX8eb4vFjrHUHo
	 RnHyScaGhMK6ZLq4q3vbkp+StLvQ7kqROjso3u0O7CEWSX1/6vXQJCHtphkICPA+RGJzz
	 MSqT3UHi/Bm43eAYfJJ+Lz6MBd7FirHbNBCvP2tkLba8G5SYbD5DeC3Kh/uUUgqi5t8Zi
	 7BuramllvkOXY47ny9cCZngMF9HICOEfY16Z/yTR6PbZmTKCXXoftsA5rqTC5Oxw6dw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798540687;
	bh=b1G1nkM1Tzj0vrf/Fy9TZ6yWdQfmvITM/vl6B7U6gFI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=JljOj0JJEf+HTMHIPhu3LhNHgfHZZ1vnvh+9kwrxzRhVtIV0qMEsfaIhowuK0ZC2a
	 A7LzBi+NB+YlcKQ6YDb1y6jKtF1tZ/cGWuMy7LZwzmdJDA32WNkzyfxuZH4rTCxFy+
	 aG7aspCpzjnALVJwN0frixOTQhe09GA8/fLdDEsBZaf4/RuIxMaq5KAbfVQqFCyCx3
	 SeYnaSfRVIEDyjI1Imqe1ukfPvAuxWEZ61bmgqeWXpLGlYEuzRvbPUbzlM3OJypE8H
	 zf52WpVJNmeqNrr7dJFSBCxqlaW506TAzdoZvFlVYilAOk8fHvGj4b6sEALCeoAViP
	 yFeyMyz2KRrAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1CF92606BA;
	Tue, 29 Dec 2026 10:38:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DE20D1A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:38:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CF732403F8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:38:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eLksfGwFltXZ for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 10:38:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E628440295
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=EUC/ONQP
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E628440295
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:38:00 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so49299985e9.3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 02:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798540679; x=1799145479; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cXNt8125KEiZJMBTWmhRRzSSvla+t4b4aBwugQGY3xM=;
 b=EUC/ONQPcjUXgRzeWSMGrvt0w7KfvIPc4KZ+wHgmt1Xw7IxFECGkbtQJoIp2Q6YNiP
 2sG5gM3n8XcxG9vbz/TzKjjezlTpfhaiCigy8j9dQYRnN5lLWprYuHWA9z+bjx4LgH9+
 oGMPlnhKcqKgNNoCBkmg/JxPefJO6aJiWioBPqe/kgMvs2vwZvlWAVvLdjLOX5tbXxzj
 oU6HRRUqGuJiZtn+nfE22imBw1ooq58NESXpEw39EF2VWRxKJTmEwvYSaCGZpIr84g3k
 2q7NZfV3iPlTYYABhjuvhwXNjkLh0PVQb4GR0RF883B13gD9EYYH8+OJtOr+DwaO2rQ+
 +6NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798540679; x=1799145479;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cXNt8125KEiZJMBTWmhRRzSSvla+t4b4aBwugQGY3xM=;
 b=ziuaXYBul7JpIz/T9qDbUOgebv1RyVAfRR2N7B5LUAKY21xL6W4HiIJccg80Hwb4EI
 fpwG9tzPhWXKTJcYNo91/QMq3k3aMU+nOg6qBVYeoOhBZiaWcIeSQ7LE9ouoXlFeGm9e
 wtUbyHIsdjIPmqQ6yxn6GaNbgboLE3b33pKM5FQ5M5Z4C449iAZbEJIFxUxBaxTRDMH+
 W0IgqMzC4qGNBlxv+ES5LolQ2XHU+CH5GgKVqVUqOckwcxrcv5AZxxj/T31qP5BEtcRn
 PK8gNbms0iUnHlNjZGjZKUTTsyX+3Y0lSp0VUW1I7ztCBiNO4R9NLUrNwqlAAzDcMSoX
 Zw/A==
X-Gm-Message-State: AB4q+uGUaJ/SZanTwJi+vyBRrm1roZO2NdVeUb1cbZTT205RHo3y+Y5H
 QAbvi3lyCBbEOdh0yrrv/MeMsoV8S+85cfGndlokCFFBgwTYiWAHRNzZ
X-Gm-Gg: AZFdTZfZVWCx1ikH0McVPhBFwG0vsxA0ogmfg9yRL26mjZR5/bA3yH+B0LF4+8zAJwF
 RfExIm4ozLhDauc7N6x95MTx44t9chCJJzNNG7hNfAPPUKE/6kPwKG/fvqfs4VFLeyP9QHuZbmG
 YwznTGymBFHU3HuLoBdj3NbhE16Xyr8o451CJ+OE9jgQke+QNGTVVGOC23z7343GKaNZrGmoaJO
 y+JrhZaJdFXN68eB8BQiBXRmgE7ozePJAJCEtegqu3YaWjW+JgdEU7vZjYEiRId2t+6uFiZW+9o
 3lQBzMQbMWkWVUIV9YkacCuKxC7HF9e2r8H3UmJAlqBut8EQQFhlOjONzaYbjJxP2Y7X8/IdYnU
 8+iS61kTgRkCgMGNGYgps9Dey1zngcGaPDMcwe17Nyrya0mcc6r1hbzbFs/JZvJQ5gwEW+H549b
 49zwKQOJ2eCh2AGKAX4LoZ2McYD272b/ScTVW0wCMmxt3vrNx084h41pxn6d8MCz4Q1Tlv56EvP
 Si6iI/Vq8njHonvKtiebdrTjtpRrHIVOLy+FHz/zUs0yhmz4ey3slhiejx5cYVnEE6KeWt5yIJq
 AbNl6G+tqcSin4A0XEqvG9aLKdrsE1ylJGS33ZHn+LshaIm06ZLcp67HIeh9YAGZ/OwfX8NKcb6
 6oj0H6RINmcNuTO3v+A==
X-Received: by 2002:a05:600d:8:b0:4bd:8751:8a59 with SMTP id
 5b1f17b1804b1-4bdcf8ab6b1mr257206995e9.18.1798540678524; 
 Tue, 29 Dec 2026 02:37:58 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm460564525e9.2.2026.12.29.02.37.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 02:37:58 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Tue, 29 Dec 2026 11:37:56 +0100
Message-ID: <20261229103756.2438625-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <azOCFem8RBsA80Sa@windsurf>
References: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-3-angelo.compagnucci@gmail.com>
 <azOCFem8RBsA80Sa@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v7 2/5] package/python-pyside6: new package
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

On 29/12/26 11:20, Thomas Petazzoni wrote:
>> +	depends on BR2_PACKAGE_QT6_GL_SUPPORTS # QtGui OpenGL classes
>
> So building PySide6 does require GUI support with OpenGL? You can't
> like have only the bindings for QtCore/QtNetwork and do non-GUI Qt
> applications in Python?

You're right, OpenGL is not needed. PySide6 skips the OpenGL classes if
Qt6 doesn't have them. Widgets can be left out too.

QtGui has to stay, because the PySide6 CMake files always look for it:

  find_package(Qt6 REQUIRED COMPONENTS Core CorePrivate Gui GuiPrivate)

So you can write a non-GUI application, but Qt6 must be built with
QtGui.

> Is it because it's easier to re-use the CMake machinery with one
> package using PYTHON_SHIBOKEN6_SUBDIR = sources/shiboken6 and the one
> other using PYTHON_PYSIDE6_SUBDIR = sources/pyside6 or are there other
> reasons?

Yes, that's the reason. They are separate CMake projects, and PySide6
wants Shiboken6 already installed when it is configured.

>> +PYTHON_PYSIDE6_CPE_ID_VENDOR = qt
>> +PYTHON_PYSIDE6_CPE_ID_PRODUCT = pyside
>
> Do you have any evidence that these are the correct CPE identifiers?

No, same as Shiboken6, I'll remove them.

>> +# The modules are built in the order of this list, and a module needs
>> +# the ones before it. Keep the order of ALL_ESSENTIAL_MODULES and
>> +# ALL_OPTIONAL_MODULES in sources/pyside6/cmake/PySideHelpers.cmake.
>
> This is not very clear. Do you mean that the value passed to the
> -DMODULES option *must* be in the same order as ALL_ESSENTIAL_MODULES
> and ALL_OPTIONAL_MODULES?

Not exactly the same order, but a module must come after the ones it
uses, or it doesn't find their headers. For example Widgets must come
after Gui. Following the upstream lists is the easy way to get it right.
I'll fix the comment.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
