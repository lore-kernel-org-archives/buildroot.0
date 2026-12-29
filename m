Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B511606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 10:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eTkZR3AT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+MdWBAf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 45DBD80C2A;
	Tue, 29 Dec 2026 10:38:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id flid1O9Dty9n; Tue, 29 Dec 2026 10:38:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6F4F280C3D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798540688;
	b=VGwifXc9XnHt5Z8KIuRNQVyDUvmroLrczbn0IYHgYhWhVO6T0e+xVev4PNp3lhiTnoue
	 0V8wb8s3SVN6Jufp5znYsAbO/Q0D0imuxcrIy2UXWuJQTgzU1r1EfVteBH9nhVOlDfMjU
	 lZRFQgumwTah66I/HvhQyG5GVdTPeSqKoyR2C48/AFk7G80XQzYLcA9bCyyaAGKEJz08I
	 qR0Ib9hEC8Lf+/LgZjsDbiF+wiTthB8XMHcdZ/sL7JRaxL1FRcgM6J+vCxsrkF1gRwobb
	 7ZFCzBXsTx3ITwKg+6Uct2GEKmOQAWfSY3TsiTpcmpvPsBuOcFIaOylj/VWOgG1/gdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798540688;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=iELx7bhxWFg6LM6u5YXjP9S5dpnC0NNlR6q+KouJ52Y=;
	b=tbmIyVkNmG3XicgyyYwdX2MhM6G+j21lKB3AxVxcBlwZIwckVbFVeYy9I5EzwHcNRI7p
	 4bdLxBAveQVuJyeogcJyRNsrQmpuX6cxpO7tb5/uIclQIK0axvtafcNGboEG9o6spSP50
	 RJZHFjL2IkUQ9yEBpVa62W0df4wnBY5sYUeHjZHjBxAxqlP1ix1DoeAR708FXjs9J6HtX
	 BKr/1wcdLFY/J+5v7id0RGCyJBcaNOoKeKkBJVY2hIpnaQwYP3av+1QcHrT0aCkqfkYMU
	 iDB6bdlnVKT7SK1AP6qSic4SugCjCtL9bnQclnCfv6KmT0efKMwJRHKpJ6PTcut7Msg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798540688;
	bh=iELx7bhxWFg6LM6u5YXjP9S5dpnC0NNlR6q+KouJ52Y=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=eTkZR3ATBCvI9N98pJ2NrfSJPAJQySRlGRBXA76mQkDxZGoZhKl3z78E4lNDDFgw/
	 q+QXjEAnBWXqySLEHGw8+CbuacOWeA14NPyxH9QSm9DM/wpFDAktbsaBw0bsEBbMjJ
	 rWm3X/EvSz8NSLwx2dmwAZo3T1F1ZGOhM1mH9A/r2wp2KRXWsurJuHiqtL17LUh9+t
	 80hHMwy7sOXco+Kpwq7NBed9TQHvq4AK7MfgN6v7YFxbgbEUxGFzHYbWYCKOFK7la9
	 0K5mBfqJ5TjWOuTqM7d/QRDNfPi615awLlA6KMBUyrzzlLjM4/VZo5w7jL+KPjz0uD
	 rFUfZM2tGPNOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6F4F280C3D;
	Tue, 29 Dec 2026 10:38:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D16111A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:38:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B7723606BA
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:38:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g2s_c-R9gt4R for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 10:38:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D46126069C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=p+MdWBAf
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D46126069C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:38:02 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so42300835e9.2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 02:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798540681; x=1799145481; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4ruBzD4BN0cuaqbro2A4YwT4zfMpHHaGvf7hxbeeXCw=;
 b=p+MdWBAf7S6T84nq2AShlTOW0aCiYv+2Rl0p/c+MEvwAn9iY+t8GJ4BHYQNh8fZ4pP
 rJpeYHZM6/CGPOhpbMQ/FmdFHSt0R2XV6R0LcRmr24Fh374j1I4a2VYHBZGnXoLDw+tS
 m8cgUOeqmLmUsmiBj10cI38q9nx1mIGYr6k9CdnleJ3dagwYNfgUJP1AT7Xk+vwklcHJ
 fGlM9ppc6ZRdY9YVHLe41QaBXwShfPopFSGCJMfyvGb+RcWMsrxqZ/cwZC1aVmFzYbIo
 zr9Ad2YbbEibhu7SmXif6pBvJ2JdqCOn4AdUiF9zFNas2Bo2n1uM/DLBHehMNoX0YKyz
 R2Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798540681; x=1799145481;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4ruBzD4BN0cuaqbro2A4YwT4zfMpHHaGvf7hxbeeXCw=;
 b=261jkYgHwWUTzXRChMIVzNvO4cxydgpRRfmh8RuaGbFKrSL2y0C6/ddj+hEDSJsr9i
 L7tQ6XVnU1TajS2zR7tmDCS9QPO5mc3eV7dDkLXuEwVkUe+lGRQtOmY0EofvfPlAdGEk
 y8+tTCQdbJLtMGxoK1EB0VgenGLzd1O3mSadLT887QDonwDxR0HuzvS68WflgbYCscCi
 /eOM6/KNl3/M6LOfU7qG3+06/+N+YQ6HNUOirFdViPki8rgT/w+E3vxP35eJ8KWs2YQn
 fy5g27iK5Pvj8G0CZuiMvgoTB4ZwSYTJio9vX8KsjJ7MfNaH2aU1ds1h4Kzzy9VE4I3h
 /MTg==
X-Gm-Message-State: AB4q+uGh/j6jwD3vb7l7W1lG3ncKTa93uEucxDyqvN1f5GD6aOE8KF0I
 dhuou1aww7WhF6YlBv8N2Eh2QH2AH4hwalecgicvlXtOxa9QguqQGCwu
X-Gm-Gg: AZFdTZe3ejyzNRJoBdonAyKzeCFZ+CiZ47sNiDSj7FnXTeLma3XSNtCrZSMxsqQjQbk
 hJtMV6vG8toFajeVNcuKQ04CtqyrZ6Ubhm6bL+B3uiQx06HOnXOucvl5MtPiKCtw1Pv+MCUZXdS
 Q85pu0ozHeC++l7Dy4/whgabTd50qr1XViLpGssIw8LYL711+PAaTC/DqeREPLgZMPdrytgKh1k
 iWZHvhhC0/GVSoAwc6QFzUpQH1T0zQbYjpOdJQw6EKelDHowegs2vQFVkPr+r19WkXw5z/DRqJc
 BSyMxIH5eQnw+674xSU4qYjR+FDKXzWK48E9xYgswGDA6iWUTXzSIjYLZ0BSvCT66o8V1fTu6BB
 GM6UcVig6G8dk0qLwENBfp3rCS4Vn8E6thxdQPYQgTrH0ApPdc8L3MuzY8yTMCCwHauyzS9rOwB
 UFMHM7oMNdXN4J90wB7OTp6I7dOEUifmmaqwl5Pgdnsyp8Ihdto6UoWYJGe/CC+v+XHoqzYpHpv
 uBPvgJUBqs0gv8Y7+AlG1sarohCg3jc9tE0gtMm4k0zE6xiuZCt+YCVqkz5V4CgHaqXCAyodbOz
 RzqVZwhH09oxt9fZuUdFIniJMMHgxenDCy+/vDGCZ26D97yLjxc/XP47G/CnjtH9/52vTZ4V
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id
 5b1f17b1804b1-4bdcf89135amr328848205e9.11.1798540680718; 
 Tue, 29 Dec 2026 02:38:00 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm47590823f8f.33.2026.12.29.02.37.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 02:38:00 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Tue, 29 Dec 2026 11:37:58 +0100
Message-ID: <20261229103758.2441615-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <azOJzJ6lcHnI87iC@windsurf>
References: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-6-angelo.compagnucci@gmail.com>
 <azOJzJ6lcHnI87iC@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v7 5/5] support/testing: add
 python-matplotlib runtime test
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29/12/26 11:24, Thomas Petazzoni wrote:
>> +    # Without DISPLAY, matplotlib takes the system for headless, and
>> +    # refuses the Qt backend. With a QApplication running, it accepts it.
>
> This comment is honestly quite confusing.

I'll rewrite it. The test runs without a display, and in that case
matplotlib doesn't want to load the Qt backend. It only does if there is
already a QApplication, so the test creates one first.

> I find it odd that a python-matplotlib test brings Qt6 into the
> picture. Shouldn't this be split into two tests, one testing only
> matplotlib itself, and another one the matplotlib/Qt combo?

Makes sense, I'll split it.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
