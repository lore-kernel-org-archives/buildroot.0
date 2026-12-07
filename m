Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD42606A31C
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 21:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d6Xip5jB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXCbPsoZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5BFD060606;
	Mon,  7 Dec 2026 21:11:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6DCawz4PJVq7; Mon,  7 Dec 2026 21:11:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A5BDA60609
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796677913;
	b=ewk9GxQxTT7dH1TUXW3KtA7a6YcN6M0rUFm5wBDU1Sip18F8qjPp8hZXRvV4uUq6KUJu
	 1BUWkalfhCzF2H1ySW3SS9lBk6hnX3jL8LBW73BVXj6yAKZYjUbFuYnc2PH++gAqqWQH1
	 hXXZHAWh44jskX4jp+FFZ7aW+fHq6f6OEJUEPRiAbbOIVQ8OkXdCYOaiEWyKiTmpwDXQv
	 FXBbE0F687lT5x7yDEgr6p+3EKzDWfFDOrt/dJlWhAcw1lzSVer+BDjpKbBGjG91tfrW+
	 Uztli8JQ7KC2na+K/noV+Ovmjt9wk7URuf8zSBRfvovIk0GNR09wnYBaR4FsDimmhrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796677913;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=w/+lbglaJEr0BNG/zyGqSdVcJSjmSHCllp1MkqnMs5Y=;
	b=LagEPVBe5aFIvVnEfYd8i/qTh65+64jpy/t0BRhyYWxTmhEkxX91gE+eSiX2YhIVl8AG
	 A1BD0vGRUrbo3sjgxy3T9xsNooCe+9nscJfeKVg6I8Jz4Y5zyYt0Phs9R1ST9iYCL0nYa
	 EGJqGjaEBe0Ka9FShymxzESAy9UnLIpgRrq/sA2bdPN5CJFrHwCnF+qeZ7Tdt9vS2ewZ6
	 nDiWHthXoq7uHmZXOBozWVK787adRa07c3WDPKJgT8YWQaxWfcQB4vBksm7otlLmBrCGR
	 ziKrdGQ1JLh/gBuA4Ijh+VmKSa+DkaVmijgEp87TLRCiPvyIwYcjab3T6ubDd65kD0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXCbPsoZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796677913;
	bh=w/+lbglaJEr0BNG/zyGqSdVcJSjmSHCllp1MkqnMs5Y=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d6Xip5jBq36PNKTKj/GzX+FvGc8I43DT2bG1ZtbjfJ/nWlV0UmsjuEk/Ta9SR/hZN
	 XBdO6sBTRbrPeSW4BC1hjisA4/qop6bAzof/UuPOeYQFwOzUCRjtORxfQ31i5mmFGP
	 VgmCsoExuwi2gTHa95APMAJsNrG/PQ3sp95Ex1IC0evzjYo91NeMSRFWLFO55Hv+Bz
	 Rfr6KIfErkrrr7phaNC01LgNTO4KGfQGjHYxNv8yKGCtbQyJjQrq1nZp1g/ykJPyKN
	 oe3lwmEmcyQboVLK2EfEj2gqvpj9B/3zZZoyWse40zI3GNpaegsN8ol536CR75Ku2u
	 bP9m/CXdfKP/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5BDA60609;
	Mon,  7 Dec 2026 21:11:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 338C432A
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:11:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1951760609
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:11:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PTByef-Ty1UA for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 21:11:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1728A60606
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::12a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12a; helo=mail-lf1-x12a.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=wXCbPsoZ
Received: from mail-lf1-x12a.google.com (mail-lf1-x12a.google.com
 [IPv6:2a00:1450:4864:20::12a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1728A60606
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:11:50 +0000 (UTC)
Received: by mail-lf1-x12a.google.com with SMTP id
 2adb3069b0e04-5c3a2d1c96dso650787e87.2
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 13:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796677908; x=1797282708; darn=buildroot.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OwcDjMjPU1zq1C79j0+tjRB9swusyk+Gl4mykfRzYlg=;
 b=wXCbPsoZr5WZO6/GSoE9PoYC2dUjjOXJ/WkHm48d5zR3bjSkCGBzJIdLKrqQvw2wsL
 9nCpB5xnVgMChI+Dt/WopE5OpObVCeMklm6xPojfXFJszsMnPDvDjxpBAp6T3mypZKAx
 AfQ9fPhS8Xsa40uM+pHTAy6PfzdvwM9Oj/iueStnYe88TmMM8w9nIXRVJJu+9oZNrD9c
 5o4dvTxhmey/2LfPjP9ZvN7BhUtANQt5FL/nqLBH0YZPNt/l2KSBJmPET/d0R+ubiXKS
 om6BWNffGGKf2C1/7OddFWPJwJajDdx6ztimn+N7djfPSZvav7E1KUSQgLpOkXtdA72N
 SyQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796677908; x=1797282708;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OwcDjMjPU1zq1C79j0+tjRB9swusyk+Gl4mykfRzYlg=;
 b=rGEk2ckmaYBec+mBGBkLERO1bX/JOuyClwfx1cXSw4l3tkBHjEQznLVGt3BhPN4ELu
 x7t/x2KPLMU1ZEmn5MNXuymbZv6dPyDqNU8RAMdEnnmvv9O+0G+XJ9didsdgxFPMRMOY
 uTWuBgROnfvzV3nDDL1aEMT++P83qZ4VbK0eMdWdBRqCOIACbSZCO9izyMWsegId3wFV
 JijzCwA0eUILTD/RN4ZRl7rnTY2FnxJpuVBNtkmChxY+CzbAOcBmEtlPJ0hEbGfzsL7o
 E6sW+rMYF6QJYSAu2yPwFDcwyjxxZ+vTu0gL6/jMEGoRwRbRZK3hW3y+iDujNxVY6b1R
 N+cg==
X-Gm-Message-State: AB4q+uGOoRFim4JqlWnthVqQzUEwafWue7B/1FCZAPO/bSBcdSJhXOdu
 N9tSu1GL8OvGEz3bqusNu61UEo0goyvDkzj1T8hCIrvtyYBZthcK+hlitn0Db33ERwUae4A9EQA
 ZNfihci5hgvY0a4LCuDEiGc4tkHg5z/Q=
X-Gm-Gg: AZFdTZeAZP9sOWcH+Z4LH+bwh4ryXc3mrvnTsRhiAMnS+WwkAEYlBtPvcBx+7vzpc27
 8IRLk1y1UPzhcb+HxYDFhSJ/E6lv9hoYaWkk24clJlG5HVFwXq5BESu5EQ3Xtc0+QF8SL7izKAk
 YpXQjbOBKqFtWaAj22LB8vmMz3EOGbcAPvt8WtMwtgU6fPnB5/pINQQqd/kWmSmjUcVK5zCwsb5
 bANxKKOI41mj+PvNjEgp6i3ZT2stkrtyi0KE01p79VIEJYivKByxWcTFQdWxhFq1+KK6aHpfYDQ
 /rdVbrF+o9oXAcgAThwhwJFqTzNsjUUr9AfKvb6bfwnJC1X+OxAeEBi/TW/YMG/YAjA6jh9dj9P
 o8qRuX+7Be4DAIuKS/d9bYj4tGJqCp6Md51CWEoQ2H3fU74pPtYSB+GjRooeAlCjZHYjRbWOhM9
 V139B5Ngst5LZnvk+tOpp0wEFu8Q==
X-Received: by 2002:a05:6512:3d8c:b0:5c3:a5e0:625a with SMTP id
 2adb3069b0e04-5c3a5e0631dmr697193e87.15.1796677908140; Mon, 07 Dec 2026
 13:11:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
 <CAOMZO5CCnMK5=7_zxh4QX4ZRocpBkVM5gOqMUzdeMS64msZabQ@mail.gmail.com>
 <CA+TH9V=YS7P4gSGouE8c0ZC0Q6YK9KcijWH7oYL_UKHFj=hk3Q@mail.gmail.com>
In-Reply-To: <CA+TH9V=YS7P4gSGouE8c0ZC0Q6YK9KcijWH7oYL_UKHFj=hk3Q@mail.gmail.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 7 Dec 2026 18:11:36 -0300
X-Gm-Features: Aa3M54riyKv8Yl1fMFMkvE24BC_-uCO3fmKtDG-FMtiTP9XVoAyRuGIUy8lBOhQ
Message-ID: <CAOMZO5ABou0qf+ZheZQCEfQsiMwHOu16kMMOkRAOXSEWvcjPww@mail.gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot <buildroot@buildroot.org>,
 Jean-Paul Etienne <fractalclone@gmail.com>, 
 Kilian Zinnecker <kilian.zinnecker@mail.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [Buildroot] [PATCH 0/4] Luckfox Pico Mini A and B: new
 defconfigs
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW5nZWxvLAoKT24gTW9uLCBEZWMgNywgMjAyNiBhdCA1OjU14oCvUE0gQW5nZWxvIENvbXBh
Z251Y2NpCjxhbmdlbG8uY29tcGFnbnVjY2lAZ21haWwuY29tPiB3cm90ZToKCj4gTm90IHN1cmUg
dG8gdW5kZXJzdGFuZCBoZXJlLiBTaG91bGQgSSByZXN1Ym1pdCBhIHBhdGNoc2V0IGFscmVhZHkg
ZGVmZXJyZWQgb24gVS1Cb290IHVuZGVyIG11IG5hbWU/IEJlY2F1c2UgaWYgSSByZXBvc3QgdGhl
IHNhbWUgc2VyaWVzLCBJIGRvdWJ0IGl0IHdpbGwgbW92ZSBhbnkgZm9yd2FyZC4uLgoKWWVzLCB0
aGUgaWRlYSBpcyB0byBnZXQgZmVlZGJhY2sgb24gU2ltb24ncyBzZXJpZXMgaW4gdGhlIGhvcGUg
aXQgY2FuCmxhbmQgaW4gVS1Cb290IG1haW5saW5lLgoKVGhhbmtzCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVp
bGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4v
bGlzdGluZm8vYnVpbGRyb290Cg==
