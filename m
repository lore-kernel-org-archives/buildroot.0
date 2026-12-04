Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E885606A335
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n0rstMXG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4AD3040E95;
	Fri,  4 Dec 2026 13:02:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qd4YXOMgEaT2; Fri,  4 Dec 2026 13:02:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 76F7640E7E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389363;
	b=e+lXpaqzwz4O8L3HJZzrGJaBDy6KpgDBUQL3jMV+/0TGuXNAvi6Oi7cYx2kJ0WJ6ndn3
	 caAl6+It3MFKFrB9NGCQ2BEfS2eiBiY10ctVjYLAiVELS5jLKCqbJ+wVUqLcPqMt3He1B
	 52WMySAoH4+P4E4I+SufU9xa7+E4Oe91mTSIGRg9dgmPWf93ilrgBeBY8XM8QybU24R9I
	 lAzFJS6AbI0PI57tW66lpLBkR8f26KesDdgbbAyKwhX0DRjYy62RUpak5n1scYTlNuRPJ
	 H00yZomC7jL3RpfUZVoWHm9lkWPW4N5VsPzGI1KAckLlAx2vrMzRB6jX/Ngh/+Df9xQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389363;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=KAMNECKFJhfbVVDitnzU/0rC71z/VJpwz6g4XicVeFU=;
	b=sCcg0TrLqGlga56bMCxwWhd7g21jtIZxv4OYW7K+4iojU6toa8tdd2MiTiS4o2QeD3p6
	 hia/KBbXjP3w9unV2H71W/u/nfSXTHAqvNP2S8HrF9jEyMYb2iseMDzvS+oJB2yq8bW4q
	 8j7X4YnUYDMKg4A0HfsE/gMQAaOw5srWWdLFhG9SFGCkgE7HteabRw7vLDHWP7nwrzl07
	 9fbudvVRcIrlR+OTX7H0ugJTLSXIpsj244Kl2cxDPc9mx8ORkCQ1f041EUPkbgFJ+0/Rn
	 suq2tXKYETRKxMJDdj157iLLX2ZK3XzOjkndq0HiCApUXXpRTPdErfjwJMAIByh199g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389363;
	bh=KAMNECKFJhfbVVDitnzU/0rC71z/VJpwz6g4XicVeFU=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n0rstMXG73BLINjqlFLXhiN7lUDwR8Jm5pFO8nbaL1IqaWMZ2/ZCmvzgx1fD89nQ8
	 Ongcc7NMsfXwMVNrM+itiPHQJBf05ODzwyaP1pRbgSlehHysYcufDnoASEJZTHVmvg
	 YbtGer5tLsO/5pqulvMxoY/EWs+/5lq9ax7k9f5NxBqBlxJB4W0vZaDTJ4yb3md55k
	 RyRSGdmngB6Hjz2dWfqDphn9p4FcVhrXrB3Tp/It+ITJ5E97nOuDQS4YGOMTZ1kBPd
	 ScDAYdSEIZ6xBL64vd70vnyp3cSmQ6YhcYlw1SJyYdPY+K5hVuR/3ukUPfD1qrdDzM
	 Qwv3/v6M+AzpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76F7640E7E;
	Fri,  4 Dec 2026 13:02:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 79BAE9D5
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6BA2B40E93
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6PY_qoqsFOSe for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5A8EB40E80
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5A8EB40E80
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:40 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so837561f8f.0
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389359; x=1796994159;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J75vuWGGIhIMKa7pl8xbE/vBnOhTT5HJof1k102D6GY=;
 b=yEHJf3TCjh+y+s7eWiOWTzZxpeVAEYHFaMT7TDNoLG2WafWHZtc4ePcA2kh5876MhZ
 /OJV9x1+7GpYH3uuwUzKXJdZQZiY6q3GNdLVa1Hhe3lBhevOrG0+hqP7xxwaiKPATsIY
 y0NvT6a9u/CwA1c9K4vQxB7HDTrWZ9J9xXv6v1NOnQSXG9LxmC/D8zVPglCkl+LeMm9I
 VWu+VNm13pbGu7RVwIJNaunsT9Mk3rOsxsdTib8uhJ+svJryLy/+d8DNNQdxdpFgquBQ
 QDPgIADoao2vmK0sWxCyGGejisIsQdPJ4tuJ/t4BjlaZQTqrL3ZTEPK2NJ+3OwZ4nhgr
 zA1w==
X-Gm-Message-State: APuU4Z8J2Q5pSWgocHMo4zG7fjlfc0DhRCVQnfs3De21EkC+IJTJjnM0
 SfTJvGXvBXwjphOqtu+t76im7qR1qdLDgAAlWn/83hbJOAG+2cvz0po3ln5PAoEv+wsRR+hihj2
 Pd5s/8zI=
X-Gm-Gg: AZFdTZeuJhayxkdqsojr401GfZU2UJm52w57G78sO+/gdyZlj5j2hzRMkE40C0f3/r/
 sgH6RK08TyTYym4AbL9qnsdiJ8dt1iZErclVkf0Vx2MbGWk2b7ESL4d9dsw0tt7Es8W8XDWkZrn
 XKzsMGY0yJ12laPiQSDh3w30Kvx8sPPa/E7BhCQA2D1MxIFX5GjUy9iQtOiNRRny/SOdkoXKPak
 I6yDw6Cj/UO+wu3HtwmTKCLwbRrLDXzemgtBe//Qo12mDm1nKmT5sb4ud6mSnyDefqtCZXS23++
 HlbPJFny0WhIejKFJTcX/Kx26QaRBXCn9Wm7/9yJzDnAu/TdwiePJlFWGazi2x7ORNyUnqT4Puo
 vEpt7/rZ4eW7BmUKHmQKU86bPZesot6+3K9BUaDD9WRwWkOsLwG8RjEHfoTBKUuDP09qJn+JOtT
 gXdBL1zaM7yhGfSnMivSoSb9xSf4+wer+T0fJRGnLEAooDNj6gE+jU+ms/iDicxDCuGpbmcspcM
 XEaq01rtqbOnwkhcDIGfWmLg+HGQrHgnJXUWILhi0Uxuow6cb1D9+FHJ6mYPSr7zj6ydyR4urAp
 42APPtJo5Na63p8oPr2wbuiqRbkIKHM=
X-Received: by 2002:a05:6000:288c:b0:4a6:5a2a:f4c4 with SMTP id
 ffacd0b85a97d-4d1ea69ccd6mr4926896f8f.37.1796389358907; 
 Fri, 04 Dec 2026 05:02:38 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm5388133f8f.53.2026.12.04.05.02.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:38 -0800 (PST)
To: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:36 +0100
Message-ID: <20261204130237.1525897-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261123220017.3955658-3-angelo.compagnucci@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 3/4] package/qt6/qt6languageserver: drop
 stale hash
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
> qt6languageserver has a hash for LICENSES/Qt-GPL-exception-1.0.txt.
> Upstream removed this file in 6.10.0. The package does not list it in
> its _LICENSE_FILES, so the hash is never checked. Drop it.
> 
> 2025.02.x has qtlanguageserver 6.8.5, which still has the file.
> 
> Backport to: 2026.08.x
> 
> Fixes: 05cd38635a1c2a8e6c44170b5eae8488b0c7a104 ("package/qt6: bump version to 6.11.1")
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Applied to 2026.08.x. Thanks

> ---
> Changes v2 -> v3:
>   - new patch, split from "package/qt6: drop hashes of removed license
>     files": only 2026.08.x needs it [Thomas Petazzoni]
>   - add the "Backport to:" line
> 
> Changes v1 -> v2:
>   - add Fixes: tags [Thomas Petazzoni]
>   - say in which version each module dropped the file
> 
> Supersedes v2 (in part): https://patchwork.buildroot.org/project/buildroot/patch/20261123212022.3748880-1-angelo.compagnucci@gmail.com/
> 
>  package/qt6/qt6languageserver/qt6languageserver.hash | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/package/qt6/qt6languageserver/qt6languageserver.hash b/package/qt6/qt6languageserver/qt6languageserver.hash
> index cb91c6fea5..f4b0727a54 100644
> --- a/package/qt6/qt6languageserver/qt6languageserver.hash
> +++ b/package/qt6/qt6languageserver/qt6languageserver.hash
> @@ -8,4 +8,3 @@ sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  LICENS
>  sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  LICENSES/GPL-3.0-only.txt
>  sha256  da7eabb7bafdf7d3ae5e9f223aa5bdc1eece45ac569dc21b3b037520b4464768  LICENSES/LGPL-3.0-only.txt
>  sha256  9b1f50aae6267f9d5e0ceb6775ee86450262c25ec7c0573e151fe5d3f18a4700  LICENSES/LicenseRef-Qt-Commercial.txt
> -sha256  40678d338ce53cd93f8b22b281a2ecbcaa3ee65ce60b25ffb0c462b0530846b2  LICENSES/Qt-GPL-exception-1.0.txt
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
