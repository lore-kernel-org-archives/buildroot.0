Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1736E606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 16:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jZwdNzt4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9BA9C80AE7;
	Wed, 30 Dec 2026 16:32:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AEkpMOQMnezC; Wed, 30 Dec 2026 16:32:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 33EAA80986
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798648358;
	b=JpKd5szW8Xdb//gEoamhfH6EWN9lwElftP9eOhhSiDkLX5dti9I3TeaguJPNzlDhLx5N
	 oiYUl2AE23whtmE7/oJXc6ODmoz6t14SrMkPYppRDAP5bMNiQdWLS2WmrT+OwXogsbPJ8
	 S4J8ZwV9WM15TcmkGyD9QNFKFNEcyGxZ9HmdGS0MV8HA9Pq6W5Sw1Sc9pxk7nrOQw08ou
	 WTA4j9cZ3ghqQV5yjqYMxrJB4XL9RtW7RVVgVy0aiqXuwAVIet82iFJHx8C+CDAM+2UT5
	 1tFdzxCsgNQdXjFxRjJb6M0SEUHZG6pON9INVhVB+xvzavO7dCr3cfRQlAWD/KmceRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798648358;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Xx9BdUtKDvlQSXHDnwRqNFJ9DuLnDGjO9oNFZbNkvsI=;
	b=FnYfnK7ql08uljVlTBpXFJyK4CFXSfWh9JvMVy8JT/gVV9Yh1D01JO0CqLWBa7jqglhc
	 Uwc14Rusa2yfWNKoeiCz9KDNBA/p68KQDahlUnnbyZGwU892/pg/D5FW1eXZ6TWbIEZPN
	 EcLeBuBY4zApmTnGzYNQWOnF5whU+KgRkDBN1To44COlCFtfI+sLBq6t9A8oOYV6Qn4W+
	 kNl5psfKdUz+1CQI45oC1sNUuWYLSMhh71Qa3XqNj+GlYdZoq18Ml2Ji5H3bRokZtCphO
	 a2c09qGw7MthS6LUMd3Mmx4sEzwXM/WrqD5SRkvlxDKILe/7yKkhHBueiGFn4T3Fs2w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798648358;
	bh=Xx9BdUtKDvlQSXHDnwRqNFJ9DuLnDGjO9oNFZbNkvsI=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jZwdNzt4viqF6FNMXEyBxqUNmBiehagmXUWsYxuJ//YAD5O2v6HSleQScogjtya6I
	 6NhxSdLMAO+X7giLUQ4sOhXXKqSGBKM4PMOlqgxnjDKenz3CA7iy6UB3MNJrXaIDTC
	 6Nn6CT8n5nRLAy01X1tdxTIlDahor2BAWY+Esaxln5y9jCjAEGwQbZvMNUVAuhi+6f
	 ovYxpG4IaiD5BfNvVMxshdLusofGi19oYJ9u0y74+ZhPTFyayyO4Vx+bzoBxCbcPn7
	 3kRD6dfKET2TJDg3L1iCCwt7Gku+v75Ha/9rEuqEQDWBwrpLSjMWwDtGro7V27Dnd5
	 un9gyhKev1CxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 33EAA80986;
	Wed, 30 Dec 2026 16:32:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A9E21A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 16:32:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 87F9D4008C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 16:32:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bUYdOrHSHrp2 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 16:32:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A633840079
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::532; helo=mail-ed1-x532.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x532.google.com (mail-ed1-x532.google.com
 [IPv6:2a00:1450:4864:20::532])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A633840079
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 16:32:35 +0000 (UTC)
Received: by mail-ed1-x532.google.com with SMTP id
 4fb4d7f45d1cf-6ceed5105cbso9035539a12.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 08:32:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798648353; x=1799253153;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GTY5bmcPW7YCI8Icqmmc8QSf26tzAGOZcvFJ29b3Yrg=;
 b=1cBA9eyMD9/C1gu9hUvbq9NwfL2VHg2vPwOrqzEzuUAusXBCRR/gXBjVYsltIbudNe
 RRXe+bGVKtO3kJ0qU4im5fxCsQxNP9s9e/ejvkNx+Dyfba64RvvOqL78yDf8VLlY6KGr
 jy2C/54JPRVNmbAB/ROcht+imEXuNqRps1GTRg8kVa5o/w0LEPoxxZGe9vYzxvveo8DY
 5Nh7mOu7pjJ/FqaNHQ1mranF9Q9cCbbVUk99o1Boz2ZiBDAEPs/jlhqTRDxYaHSLWY1b
 tNFfrfN/xCsUOngQ8j+h1msZ06xB8SnTufiX+WO/+SvWDF+lzP6fbMVWWX3n/mjLjHgM
 stSg==
X-Gm-Message-State: AB4q+uFMeF5De7Z/I93nBiWRmL9iu4MN4k+2DuRK9qOkfbF+1vs24X5n
 lfge11Bk/CvjCRMybhBoW5Pp8ObmDDYxCnOlZI5CKVEHNpdLdRoE7yjXWunJuA==
X-Gm-Gg: AZFdTZfRGnkZAvwgBG3Um48nWXC5iJlVaX9FSLyt/QU3QROaw8Jtk/VAYdu4fpdU+Lc
 ngxB7pC1qzXPy9xH63wGQLQwXf+ApOgL3dZjbWH4dforP8P2xIQBLN7/AO+WeNuzfph9iwRzWri
 EJ7CuVkGfgyepLyU8e5mOqGodVtpKAPBuEkiCHsJxVEekFQqYEUXx5MWC5icaCtt4JENjT85dvt
 XMNipAx+tEv9Kc/QNjljky1jMBTtvTuS/3YsEgrl2ZYjcG/5W2IGE2GppPwhv5hFOkxOiuigU+E
 YmMmJvuCo/wWSsK7L8HE8r/baz3Y+QlaUJdG641m81BnHtQPgo1/lMalQnm10jsNLdp8GiAXokt
 56EZsv4tAYAQG8az6pfMsPZgbB4cW7cIdfz4SfVsEi7WcchP3FcP1slL6lUBAj2c+JqbLkucI+3
 w/gaCDUNDFrRDkMRiNZEN+YUBAU/Ks2Q4wMUqpoahaOdMdczeuLW3skCAVIgTCfEv9nf/gfQnru
 t0w+38Gl4gcq5p8plgVQKkjA7AUpp1LlcAgpffSzDabyr+0d4EyD8FLzQEiPw5NPVrQnW9VWrYY
 qIOyICExKeTNerGUaLwZ3ZPx3/RJ0e5ZVcrt6kYMTn/caKl8xN6jgt7e/UJPx4dQl2CAZxg74GN
 zOXbb5dNImzOLrQ5QjUwaYhOmo//t3A==
X-Received: by 2002:a05:6402:1d4e:b0:6c7:eda7:5443 with SMTP id
 4fb4d7f45d1cf-6d300086dc5mr14335855a12.21.1798648353153; 
 Wed, 30 Dec 2026 08:32:33 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6e1c6761321sm250031a12.28.2026.12.30.08.32.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 08:32:32 -0800 (PST)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Wed, 30 Dec 2026 17:32:31 +0100
Message-Id: <20261230163231.2413203-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <azTbSdZE5lK0g1YF@windsurf>
References: <azTbSdZE5lK0g1YF@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/python-dialog3: fix SyntaxWarning
 for invalid escape sequence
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

On Wed, Dec 30, 2026 at 11:22 AM Thomas Petazzoni
<thomas.petazzoni@bootlin.com> wrote:
>
> Do you have any Fixes: tag pointing to the commit introducing the
> issue?

The invalid escape sequence has been in dialog.py for a long time, but
Python only made it a visible SyntaxWarning in 3.12, so the warning
appeared with the Python 3.12 bump:

Fixes: 76cd14167f5eb3ffe22e131ddbbecf9bc61f2ef1 ("package/python3: bump python to 3.12.4")

It's only a warning during byte-compilation, so no backport is needed.

Regards,
Yegor

(Drafted with Claude, reviewed and sent by me.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
