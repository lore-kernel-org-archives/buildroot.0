Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1618606A33A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=p3cllOBP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B79B404C1;
	Sun, 27 Dec 2026 14:01:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VmKLYTUgPIjB; Sun, 27 Dec 2026 14:01:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A57A7404F2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380064;
	b=WMjJNVyuhFyeEMBkEbtAbAXLgBr++ZTjdaUqQOkiSnVz6XLArPC5WE3nOgNXpuYmCfYc
	 TgTPgrAyZLSS137pmk82tSUqJHrwDmgSxUz/gmODBXrVOjSF+j8Fawps4WoylYvJwzjIE
	 4U14JneNYvkhV+TIRb38foOtSlATs7Q4AmB/W0SKqwzExCNYTmXoRMO2KuqlL1OPdhfJc
	 wi/I1VgWAZhcRlD/WzwuzCi2Es3tuWFKaAGExSiE70d6aUoVfgyOuOUzDN1BfcMM5vFdp
	 C+AeZfTnDXwCfN8KylrzNVw8XV3i/oN6V0N3OoZ+pTtUl0FjCxmfz/QvzqdcwpIIjqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380064;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=DPkzxWusmjO06GB5JnmtxWvuSdCSZQ2hphpQFYnAQzU=;
	b=U9iCMJf/5vCxOEdtI4BI0VtAQNHfAsrVhiYq7Ge6kE1BqAw4A1PokBAgcZkT6jf12aAg
	 5wbaUO92wynJA1Q6Rw4qpQfiYW/SMfECWal/LH+4qfENHwxGzBlmYqo7CBpeUo5BcvyuX
	 fmcNMJJ+r+zsz05WEEJulnlVLYXNjux5BY34AsOFdQ0qHVbUzKNjY1/BunCAKHiBQHVkl
	 x7EA/2Vlr+agP1BzXYqHPNeeLcTrxf6J43LAt65ZskyfA9UyZ/nS6p/qzCftP/TMqmeGZ
	 Nv9B1YKogbKAuZ0Wzkpeg15KjAJJIJ5hDHOCL8cgA9ONg1OULKEtlgSY11nTg22qEiw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380064;
	bh=DPkzxWusmjO06GB5JnmtxWvuSdCSZQ2hphpQFYnAQzU=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=p3cllOBPzr898Xfbly/fV6kt4UddKd67mj7dlPe3R8x3M+Zhm0iN1K+jPpEb/YzrQ
	 Si5JowJCpLmMoAfODF2rP40VhdZAHEXodxlt3waPXJe0Zy6HojMz0PYD8BCtOiiY9Y
	 3qd3oJ/czF79lJ/GGV6GvammHusoGPLITBxUakd7tODGe4W1+4UTOSYZwriI9be1+E
	 kboRwZqYYNRTw5h4cJ0+E8tROemQ6MsqHcBTlGD59SMJMg7UazfZ4r7hwZonW8JjIM
	 6Kc7GED7FDtiXbbEacWah789BSPCQeMO3hh3573L1L9U6tJQ43AM+RX6WuHRWcJA//
	 sY5BG4kXLAkfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A57A7404F2;
	Sun, 27 Dec 2026 14:01:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 094D2A0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:01:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E0161807F7
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:01:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N_xiGQKqiFDG for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:01:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 403D0807BF
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52e; helo=mail-ed1-x52e.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x52e.google.com (mail-ed1-x52e.google.com
 [IPv6:2a00:1450:4864:20::52e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 403D0807BF
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:01:01 +0000 (UTC)
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6b47c1a3c74so5475151a12.3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:01:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380059; x=1798984859;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zRL2guFOl+TAcxCi5ouXwVeONMUmD8cDPeujpesLFCQ=;
 b=bjTHHxkp063Lbm9HGvkpvuyIZEOde4xqkncrHyykBSnMNlVtMuGlNIZSN4/T2unn6x
 W7HUv0zU0Z/ckDflLP6+K8mNfOhYZ1FTpNJ2NYsfjeeI7gx85sNbJ+m8YleERn5xRRdr
 ZZMMmMKBe0YcGJeRbjtcTr7qsWGgDrMqOHw4EW5Ld9mOf1NNgUB+QWBA52qc+LjMmj+T
 3MpW3/4ch1VprZYyVqFG0CjmWLunqgPDmQ6OohFR8JuXPuvPJpkHuOunAYMUFPmj9LvX
 CEbrfyRVI/lI+6Jco5xEjcfk5goioYh7lUKcZLrKnB08m6k4t8qbzlLelsXpsdGFVg7i
 VS2A==
X-Gm-Message-State: AB4q+uHgpBhi1/XcKCbM+rubXzB5QgQmetSmO0PLVFHhr5zrMCAJnKqB
 ApYRZyGxMkyHzFUhZTkro490U1RyBVF3bRnbewBevW8t+Kf2owznJ10pm5pmqQ==
X-Gm-Gg: AZFdTZfmBAGWCyNop30VsTGY/tJ9PUPLedeD7FvGk5a8L7ggf/gNzpnZJgdopSWdrgn
 2Cj3SReFg6QFczFnLtXUdxc6no4FLlJWDsL2viV6gH6wRNhnQXVSkRbyKH0iFDJYqBM/pBIDmZn
 WHHRViEsE+rQtdNumkXSK3wVn5LIC9d2DIjzPse2e/uqmv41kTfly7kK4goiZZ7ee/zFmFLdrvS
 XhpTaVuin2e+DVncnPgmh9fxDAHh8EBKDhXSOzU27DBqovBwMkU8Oo8MxnVk4HUyKXZnbY/Gwe0
 UcrmM0GYeCj/IHlyTmb1yrvkAOQJa6dfpm+TrmvRqWxR4N5aIs9XF3T3A/4meclnbcQHOQ7f9PY
 yYx3K1zsBeJr55GnCUvGuz15gy4b2+LLwV0mW//dyGqQoCHIOn6TA8T02/Av5YR40Nsjzoe/KVn
 749+xkU9CfS3+eOszFwIkqlewCUg94I+f8TngvP/u69ZGgSX9kDqNRHxKEU/323JCf4gT1+oiqR
 IA/dRFDwoeKnSV3cwdBqYyPcka/B4pJmNf1R20FmvOi0QztI+4U5C2kmDpRsEbFKvwcbw7VfpmK
 GWvKHjx8t48YUBJaeizL4Kp8NJPB5WLY9go18wCUlX5ZFM5oxoKjgrfMOpsw1cFiizQWf/46W9H
 QxEzreLSAmo8kdno6vK6LbyTKatCJDw==
X-Received: by 2002:a05:6402:270c:b0:6d5:2de9:7689 with SMTP id
 4fb4d7f45d1cf-6d52de97b25mr6619168a12.19.1798380059139; 
 Sun, 27 Dec 2026 06:00:59 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d3f3ae0924sm4395277a12.8.2026.12.27.06.00.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:00:58 -0800 (PST)
To: buildroot@buildroot.org
Date: Sun, 27 Dec 2026 15:00:58 +0100
Message-Id: <20261227140058.1143358-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fastfetch: fix build with GCC 15 and -Og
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
Cc: Jun Yan <jerrysteve1101@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a patch, submitted to yyjson, for the bundled yyjson copy: GCC
15 at -Og reports outputs of ptr_next_token() as maybe uninitialized,
which fastfetch's -Werror=uninitialized turns into an error.

Fixes:
https://autobuild.buildroot.org/results/e49db836b162e08f7f25d193f21286137262c1a2

Fixes: 2c25aaddc4301462a0920efd55f3f83bad202d19 ("package/fastfetch: new package")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...ext_token-outputs-on-invalid-escapes.patch | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 package/fastfetch/0001-Set-ptr_next_token-outputs-on-invalid-escapes.patch

diff --git a/package/fastfetch/0001-Set-ptr_next_token-outputs-on-invalid-escapes.patch b/package/fastfetch/0001-Set-ptr_next_token-outputs-on-invalid-escapes.patch
new file mode 100644
index 0000000000..4959623eb6
--- /dev/null
+++ b/package/fastfetch/0001-Set-ptr_next_token-outputs-on-invalid-escapes.patch
@@ -0,0 +1,39 @@
+From 7c4f5cb8c68dd16fdfed88be4501a835e2591ba1 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Sun, 27 Dec 2026 14:08:08 +0100
+Subject: [PATCH] Set ptr_next_token() outputs on invalid escapes
+
+On an invalid escape sequence, ptr_next_token() returned NULL without
+setting *len and *esc. Callers return early in that case, but GCC 15 at
+-Og can't see this and reports them as maybe uninitialized:
+
+  yyjson.h:297:55: error: 'len' may be used uninitialized [-Werror=maybe-uninitialized]
+
+This breaks the build of projects that use -Werror=uninitialized, such
+as fastfetch, which bundles yyjson. Set both outputs to 0 on the error
+path too.
+
+[Yegor: applied to the yyjson copy bundled in fastfetch]
+Upstream: https://github.com/ibireme/yyjson/pull/359
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ src/3rdparty/yyjson/yyjson.c | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/src/3rdparty/yyjson/yyjson.c b/src/3rdparty/yyjson/yyjson.c
+index a9bc5f8..5302d76 100644
+--- a/src/3rdparty/yyjson/yyjson.c
++++ b/src/3rdparty/yyjson/yyjson.c
+@@ -10590,6 +10590,8 @@ static_inline const char *ptr_next_token(const char **ptr, const char *end,
+             if (*cur++ == '~') {
+                 if (cur == end || (*cur != '0' && *cur != '1')) {
+                     *ptr = cur - 1;
++                    *len = 0;
++                    *esc = 0;
+                     return NULL;
+                 }
+                 esc_num++;
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
