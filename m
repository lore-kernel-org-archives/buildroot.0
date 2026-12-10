Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE0A606A32F
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 11:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ro11e56R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdsT/aH0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 161DF40BD6;
	Thu, 10 Dec 2026 11:27:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hvUR01Z8Es_6; Thu, 10 Dec 2026 11:27:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D2D3240BC2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902059;
	b=Kguz4WoMA6yUuAfd34n7kuF08eRhgafNeJyGX4rfHbxGQrlpZTmiwZ38KHcS1zG+yzwg
	 jz2AehWcZB3ipVk5SjkddBIQdPpN48vTkDlhRqQHrMiaE1FexSPV0/H1ZpgJW4oWQC+NA
	 7CsAyp1H15b2iRkIueyRXRGD3HV5DE0E0iKIk+YUYnIi8j9x3OHxBZlcBemq6b7Q5CUpq
	 g/Wb7g14S8/tbEZIDgx4D/7Mtk+f8UIC43CX0Ex2X2tDJUDDbtxNKGz5frsmMPgEKf4Nx
	 y1feHff8z9XaqK1Kwg5rsbGZ4rPjRdowcE1ijneFuAo2I8kRJH84kMoouP6jgl3v1bQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902059;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Organization:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ayOzIN0RzQqY01CKmDcE2L3lSX6UniU6rULFP1AhJOY=;
	b=PLV6cf8Y0V9ZpBoGo4ToCz3ubvZzSoIJqCBm8BvcNw4kihh3OjaMNxmXKfZuliWfEcZu
	 HomHagN+0UOeSxcNypSzweNDiNmUFdrylbLT7m8HfNbeHkpvzx4cNGDyntvbWMQYThSpq
	 mmL1e4OxRmP+f1B2WXQrhNAv5U/O2UDZuPXP2Kfzo3LNUeQDQq2CPJsPq8wS+89gun3kl
	 bVv74BOi5YlL1Uvkkfnd1fW1DqPXU4UVZacWWlqsaPftWh6q9eRYRwI6JBfMlfdVMD9EQ
	 Rl1wBYsxHhkouyr2zNiwz5PC91JU61IpEES24Msa6kdh/xCFtB92nH8uUgjmmZKpLXw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IdsT/aH0";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796902058;
	bh=ayOzIN0RzQqY01CKmDcE2L3lSX6UniU6rULFP1AhJOY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Ro11e56RHckQR2UFVfuVt8Wv1x3yJulfKSrYE8J8rR4ZRvMKhq8KBxjmqaLbjj/OF
	 Ysl/9XLZ5Go79Lej8gjCeyDtCB+MeWUx/SaKgGeOp2oYDNLDKF/65Tibx7IudG1Jzn
	 C9P7cys16TvB+c3AO4wFnkySoq70tSvXeqRIQ8G1E3Xlb/jcOagkUc9JDBjwB5KsBl
	 vdfMmTjILDs+KYINoEhUYstZJ5tOT7NeAcdIrWjjkGiEixmQaiqGhZgHZtExp5PDY6
	 jrG3vrTcNaHbtRNGzuuvc/Qbkoyqtho4kA8eRCrxV4DEhnjVPDRhzRIaemj6BL4s39
	 EPOjUsJbQhAMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D2D3240BC2;
	Thu, 10 Dec 2026 11:27:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 32B402FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:27:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 230AE40BA7
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:27:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G4ArPLKbYIOJ for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 11:27:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7BECE40B97
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=lazzer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IdsT/aH0
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7BECE40B97
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:27:35 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c530a7692bcso285034066b.2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 03:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796902054; x=1797506854; darn=buildroot.org;
 h=content-transfer-encoding:organization:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=C3sEtxznjqHhweJDKiS98DwW+Rj8xD/x7I2C+KrfORs=;
 b=IdsT/aH0l6Ryj/IxZtrg7fL9MfmsYcX0d/hy2LzuAUqbAd50SaF6DTJcUKxZvOS3uw
 cQDtM+Pi9pt4ZCoxucdvNzP7l3c8QL0eM4iwoNOMQ9HrmUhUtqgEqJSyTeUQWyil/whb
 dF2PyHF0hHis+W3f3eCW4zGSncaEpgIZrq8XIyGio9DJSQjmxvwmMppYEM2IxOW4lqki
 efs7226c0vUq9/LQfi7FvYdxgDK6KFH/arC7Y022zmtNLPbvQqB7KDyqq39/P/8Cq0WY
 7Mm45C+sh9BhvddLKpdLWBmvbMWy0ENAqK+ZO85makBZw8OSYQDvm1C16nEcVXVlX4KI
 TOHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796902054; x=1797506854;
 h=content-transfer-encoding:organization:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=C3sEtxznjqHhweJDKiS98DwW+Rj8xD/x7I2C+KrfORs=;
 b=zjCqz7y7+Uzo4ldPCzKa9dnGXWuoy+7iWN319OmPlWIXfUqkdTcVMYJB4xoBa1Ykp6
 sHMEEi/SDyMSONfARwoMT1LAlPXYg2tqRJFnbAdNdg/Kb4Yk18NhjHib7QWw2D6I3sQk
 w8+h8PlbOpxHKE9+MqWmRgjL0N987/js6YScwVf4HGppzpmrUgofarhMG/AsoeYYxuOw
 WDtFo7DJ9XHPWoDEZf70u2QzshfBjNlK6f1ECLyWDk1CBV4oteKEdGj1Dytjb6LmbZpm
 RXEFevP3y8/wwwv4pJJYds4tuV0RbGw5OQc54jE3sQsMlRKM3kce94QO0eLeTdoufe7g
 qu9g==
X-Gm-Message-State: APuU4Z9n5kEdk4lA2oEtXXstD5lun3RSW9mm04BO7mjiZ8u8a5NaW6iK
 0Q+ikiOGTdMo/f7IS0NvTZR01lsJatK2bmO3DqNpoGJ63nKU2IrPQIm/5W5OBQ==
X-Gm-Gg: AZFdTZctDN+lS27y/3ekpL1AliULoIqKcBdWcXMqUdhvF0O1ZyAF/x4SXPbMZtMsODC
 LNzyLALGa3ho3JevQ4NRG+IT0mSit+1908+0LlEBAcTV7vbvW6SXg3UAQF4MpfFAHEAgKDf5Neo
 rZZ/PjFoD9O8eWCHjODV7IcAPY9a8utl5UpkZFEtTBPOnCEuYr2qrIVTkAgXc39gjq200k3+jIE
 eTGhenzIsQc0zuKle1vfUieBf4PmoXRH5MREZF464yEw+bL8QqOkiENBn9vpGfzdYzodYo7qtRJ
 2aASduRtoPMWnnhQLkwZ9kBxicB3BqvZF0ptMmeiUrQh/7979Ywgs6D2vCwLOkRvyfnrMSXNill
 DU4k4DckCR8HXjcNeYK0NgHbvd69f2H6BqEWkH9lubcZREgNqzMTIOUgvqf+yvyEYCm4OpYV7hU
 rpagAl/i7g22n8+zZCaNjDAB+bNr7va8/iO8Jb742euWgGZ7hqjpraUZN2HrLOmdYFPdqJi4ayu
 m1Q6WNDTxytLnYYNybDRjFXktshSyzEcbQ+mugZo19nhj8K4OEYCCy+UrK9LsIWcz2LjmUQt6vn
 o/+fuZo9VGMXH59IbUa76OkTCol5NtPK8AZ/9Pxu6IlNilSQN5+ZkmVV0KjVkeDY2eSyOzrUHYb
 px3xP7B9FtwU=
X-Received: by 2002:a17:907:94d3:b0:c3f:dce3:20c5 with SMTP id
 a640c23a62f3a-c55961c9527mr409772966b.44.1796902053864; 
 Thu, 10 Dec 2026 03:27:33 -0800 (PST)
Received: from tollan.addiva.ad (h-155-4-122-0.A259.priv.bahnhof.se.
 [155.4.122.0]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bc7f39sm174772766b.16.2026.12.10.03.27.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:27:33 -0800 (PST)
From: =?UTF-8?q?Mattias=20Walstr=C3=B6m?= <lazzer@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 12:26:23 +0100
Message-ID: <20261210112624.1397563-2-lazzer@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112624.1397563-1-lazzer@gmail.com>
References: <20261210112624.1397563-1-lazzer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Wires
Subject: [Buildroot] [PATCH 1/2] package/hostapd: security bump to version
 2.12.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: =?UTF-8?q?Mattias=20Walstr=C3=B6m?= <lazzer@gmail.com>,
 Sergey Matyukevich <geomatsi@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mi4xMi4xIGFuZCAyLjEyLjIgZml4IGEgbnVtYmVyIG9mIG1lbW9yeSBzYWZldHkgaXNzdWVzLCBp
bmNsdWRpbmcKdGhlIFJBRElVUyBNZXNzYWdlLUF1dGhlbnRpY2F0b3IgdmFsaWRhdGlvbiBpc3N1
ZSBmcm9tIGFkdmlzb3J5CjIwMjYtNToKaHR0cHM6Ly93MS5maS9zZWN1cml0eS8yMDI2LTUvaW5j
b21wbGV0ZS1yYWRpdXMtbWVzc2FnZS1hdXRoZW50aWNhdG9yLWF0dHJpYnV0ZS12YWxpZGF0aW9u
LWluLWhvc3RhcGQudHh0CgpSZWxlYXNlIGFubm91bmNlbWVudHM6Cmh0dHBzOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9waXBlcm1haWwvaG9zdGFwLzIwMjYtRGVjZW1iZXIvMDQ2MTUyLmh0bWwKaHR0
cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL3BpcGVybWFpbC9ob3N0YXAvMjAyNi1EZWNlbWJlci8w
NDYyNTYuaHRtbAoKU2lnbmVkLW9mZi1ieTogTWF0dGlhcyBXYWxzdHLDtm0gPGxhenplckBnbWFp
bC5jb20+Ci0tLQogcGFja2FnZS9ob3N0YXBkL2hvc3RhcGQuaGFzaCB8IDIgKy0KIHBhY2thZ2Uv
aG9zdGFwZC9ob3N0YXBkLm1rICAgfCAyICstCiAyIGZpbGVzIGNoYW5nZWQsIDIgaW5zZXJ0aW9u
cygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9wYWNrYWdlL2hvc3RhcGQvaG9zdGFw
ZC5oYXNoIGIvcGFja2FnZS9ob3N0YXBkL2hvc3RhcGQuaGFzaAppbmRleCA4ZDlmMzg0ZGFlLi43
YzI3MmE5N2ExIDEwMDY0NAotLS0gYS9wYWNrYWdlL2hvc3RhcGQvaG9zdGFwZC5oYXNoCisrKyBi
L3BhY2thZ2UvaG9zdGFwZC9ob3N0YXBkLmhhc2gKQEAgLTEsMyArMSwzIEBACiAjIExvY2FsbHkg
Y2FsY3VsYXRlZAotc2hhMjU2ICBmNDM1MDI1NjFjMjhiYTQ3YWI3N2UxOGUxYTk3M2QwNzM2MWM2
OGNjOGIxNDE3OGU2MTliZDU3OTZiNzBlYWJkICBob3N0YXBkLTIuMTIudGFyLmd6CitzaGEyNTYg
IGY1Mjg4NjQ3MzI4ZDc2MWM2MTg5MjlhNWIzZjAxMmFiNTM0YmJhYWZmNTk3OTc1ZjRmNTMzMzIx
MjZlMzFmNDQgIGhvc3RhcGQtMi4xMi4yLnRhci5negogc2hhMjU2ICA4M2JlMWIxNDJjNTljY2Yw
ZDZjNWRkZTA2OTVkOGY4NGRmYmExMDliZWEwNThlNzhlYzI5NDIzODljY2YzMjdmICBSRUFETUUK
ZGlmZiAtLWdpdCBhL3BhY2thZ2UvaG9zdGFwZC9ob3N0YXBkLm1rIGIvcGFja2FnZS9ob3N0YXBk
L2hvc3RhcGQubWsKaW5kZXggNTYyZGQ2Y2ViMC4uMjBkN2MxOTcwMyAxMDA2NDQKLS0tIGEvcGFj
a2FnZS9ob3N0YXBkL2hvc3RhcGQubWsKKysrIGIvcGFja2FnZS9ob3N0YXBkL2hvc3RhcGQubWsK
QEAgLTQsNyArNCw3IEBACiAjCiAjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIwogCi1IT1NUQVBEX1ZF
UlNJT04gPSAyLjEyCitIT1NUQVBEX1ZFUlNJT04gPSAyLjEyLjIKIEhPU1RBUERfU0lURSA9IGh0
dHA6Ly93MS5maS9yZWxlYXNlcwogSE9TVEFQRF9TVUJESVIgPSBob3N0YXBkCiBIT1NUQVBEX0NP
TkZJRyA9ICQoSE9TVEFQRF9ESVIpLyQoSE9TVEFQRF9TVUJESVIpLy5jb25maWcKLS0gCjIuNDMu
MAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRy
b290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1
aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
