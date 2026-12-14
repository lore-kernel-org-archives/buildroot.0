Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FEB606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 13:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lpm/m5K7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNYMIur/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1FC7240589;
	Mon, 14 Dec 2026 13:43:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GCy38P_43sgc; Mon, 14 Dec 2026 13:43:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 605D9405BB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797255826;
	b=sZ8CfnCyUsSn1rlmaUABVxsAcaXdQmfbj9Tn/kFcUnogC0MyiZ46k30rVPyJRxKvVIY6
	 GTIDmB9pcPpRjWK3JeJVSuoRdFClnYFw/Rip3TmoLeynCycOoKq5hRe+KYvZMi+el1aTM
	 GtccNK2qdqcJISF3qb293l55riWHmK8PGbsbASJNL1g6hiPFqp8P+L+SBz7VY+1WTFdm7
	 bd/WqQjE0ItoYtqBn2vovMWjJUXl3GGAVjeJ09/leZn39JzvfDmM/ERV6uoBSLraM0a3B
	 r8v5lF520SJI6BF6fMqfRzowzhlwCeKettKkcrcu8riVY71Hv4H86GIWdzKtXOC3HKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797255826;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=lpMgY7OkKa1/EBsNmkWO/v7lOaKmzT52SPfDVchwVEk=;
	b=dKsT5S9P1/OIT5rX5A02Iy7SpNKSfDzBWCsUmHd9Ag3YGyTr/gYoxlBrKiNjwhpYKpuf
	 DCCeCsTO85N0BEhJWxjEw7QInsFrWB/N+kPUP++M1q9pHm+u/IvAbRINEu1IJiS62K19M
	 hkl93UxrC4HVTEboM6KqFNeIhbb+RNr6mjwd5a7ltn81P8f8OKybc/f45ugTjJAxJYvV+
	 qlVCIanzkdMqghiDol+jL5AJ1QJTKaAdD869lIk7cFu/GRKi4qJ5J3eCdBOFBKsWRPljG
	 QdFijEFA126Xx9ndxizcGsUmFj9Fay971Fxim0G/G+G3lw/SZILIf3Lgr1vQg4D4NAA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797255826;
	bh=lpMgY7OkKa1/EBsNmkWO/v7lOaKmzT52SPfDVchwVEk=;
	h=References:In-Reply-To:From:Date:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lpm/m5K782UnsGz6D9m2ILLgYRCL9d4LGRKeTtTgSIZ7jc29U28euFqEGx/JHnSNJ
	 /oqz71MBH8z/zaYCQcliy/bDpWcJmrRF37ro5VBz5FDp/1Hd/3lpsH8s4gnE9EvYJr
	 1q8zuzA9C+Roh89jICcWUj34HVn072Cp5ep2mStMPIROkWkLhLin+A46w5BMqZJ1tN
	 XZMuBJn4GZfJogCCvxkMUY2OVgEt6Kr4ECwAb6CsTCDgP7dUPgiozziJIjh7AxtcBZ
	 VCPDpRjTEwvHpHofeVR1x2fwKqmj0FJhIouwa4HW+tBhFAQkI6OOwK4Nsi/U9X5Cgt
	 GXhbYBw40/eQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 605D9405BB;
	Mon, 14 Dec 2026 13:43:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 26F1C111
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:43:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 191CF6079D
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:43:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2NKfXSBv6H4X for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 13:43:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D5CD36076B
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::534"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::534; helo=mail-ed1-x534.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=HNYMIur/
Received: from mail-ed1-x534.google.com (mail-ed1-x534.google.com
 [IPv6:2a00:1450:4864:20::534])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D5CD36076B
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:43:43 +0000 (UTC)
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6c36a47e20fso80866a12.0
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 05:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797255821; x=1797860621; darn=buildroot.org;
 h=content-transfer-encoding:content-type:to:subject:message-id:date
 :from:in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jJ8UOuRDnwHo3eZTGcaKVPVHzaxt9cYcvgsalsotXuQ=;
 b=HNYMIur/7KErFIUWn4kjycvUB3HcB+bTkvpU+HkaYl3V0EznpcdA1cLKbd0E1bHn/F
 EJ7f2Na5yMVMScVYwUTljzmaiY5oC4dKZhhhB9zI2nXaE/WTSPPuV5RpYYw4xlKK6Qqg
 SthKsWnCu1JP5Gi0IH2MxuS65AnOJL40LDHVE+j24YrKdfkPhK/SmJQZSdQRQLjGZrLb
 sTByoptmq7XbgRlB4YBwYTqFQIzsuCU0wdh00wMeiG32Lnxt4/l4Vmc7kTscq4Hi1BD1
 XJ2ARQP1CYOoMWRLO7czKVVa88bJ34bkQWa87aLZ7caD3OFdXN4Cic/BCtmMdmdEC3Ax
 a0gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797255821; x=1797860621;
 h=content-transfer-encoding:content-type:to:subject:message-id:date
 :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jJ8UOuRDnwHo3eZTGcaKVPVHzaxt9cYcvgsalsotXuQ=;
 b=SyNeGrybgNz2X9V7gGViUFe1wegFKt0LSanpGCFOqYUcSVP1M7xLyefW5GlCOcBNEA
 J2r9iGmOPl+1GQmkjwvmNE/OinpemX1NRkMjB0tnq7l1qkPD4onBzuaXX9r6A0MeJFMD
 6RxlbWcfL/vzTmlS50DV+l3yyQzUjiHfuQUysLJrJM1tBdLWEjECVAcFqLywV7WUt1KW
 UVzrdKyfd5rgYo0dWDItjA8PM9961CbvSytny3KtjD1L8IAWN16oWgUIIg2mE3YlabgY
 Z2qhypxEODpK/URFgl24jbqV2zIVIXd9Oe4kSlg04Pz3G+CVOJCTZO/6Fr1QflomBbzr
 Y7pg==
X-Gm-Message-State: AB4q+uHDDxRSRP0SXsqXS3rMOx2S/LHxCMlQEMqgKSymr7H7vNlAwPNy
 169fIQVTlN+CJo2zrN7GVhtDQShaqBC6dZXlvlV2fP6QiSviUFtG/3kQtJI9ph00uDHNFwpgJ5n
 3GMUX1Zh2ydp37WkguOQC4sAsuyVblZcSO/jmnZYN8LiX
X-Gm-Gg: AZFdTZfZOLsiwqQV2itIywCBKQrnpJ/sNRVcayu93zPCNubf9wOeELUvDQTcdeNlFko
 LOX03+++jl8I7KBrq7eZi80t6D5C/OrDTBw5f0yXSNW2RHlxFc6lQCfQW0GHJp3H5w6HMI9z2l0
 RzZbbgomdBLNkGTigtM8aUDojYZMz+GpL6Q+bRclNX4qTp/gOyIxlNXANVr9V2566CNy0Z+suYp
 P41ZaIbLEJGELEQSJx1gTJYLJ7HKr8DRosi1z3eESvxoxmaQJy5SpIXhd2UIUUneVEY5THV4k9p
 4EqHN3h1IO7leX/QWEbDEMd0W7dw/PZNFhXK0ZLADf8vGJc35Yw7SBi1V+HzqdI+O/3/4chTF2M
 avNFeomNvN0pVFw7wCbsgaUsM6Xn4SD89grLmprYDihgWVrKET3JB2OPUy3BmGI+nj7y/oJEEpQ
 ==
X-Received: by 2002:a05:6402:52cc:b0:6a9:8863:ada4 with SMTP id
 4fb4d7f45d1cf-6c7656953e6mr50589a12.3.1797255821445; Mon, 14 Dec 2026
 05:43:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214133352.420489-1-jerrysteve1101@gmail.com>
In-Reply-To: <20261214133352.420489-1-jerrysteve1101@gmail.com>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Mon, 14 Dec 2026 21:43:28 +0800
X-Gm-Features: Aa3M54pK6yFnK-4TBQ6MGSpLcy_1MJ2wD1nTNzB5IXFFNd2B_4BsOA6OBYF0Bug
Message-ID: <CADOC9A_sRPXYhXfJEmOV9FzkLwUJsO0B6nc9T61Y0kMhhX-JXg@mail.gmail.com>
To: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH] package/fastfetch: new package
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U29ycnkgZm9yIG9taXR0aW5nIHRoZSBjaGFuZ2Vsb2cuCgpKdW4gWWFuIDxqZXJyeXN0ZXZlMTEw
MUBnbWFpbC5jb20+IOS6jjIwMjblubQxMuaciDE05pel5ZGo5LiAIDIxOjM05YaZ6YGT77yaCj4K
PiBGYXN0ZmV0Y2ggaXMgYSBuZW9mZXRjaC1saWtlIHRvb2wgZm9yIGRpc3BsYXlpbmcgc3lzdGVt
IGluZm9ybWF0aW9uLAo+IHdyaXR0ZW4gaW4gQywgbWFraW5nIGl0IG11Y2ggZmFzdGVyIHRoYW4g
bmVvZmV0Y2guCj4KPiBGYXN0ZmV0Y2ggZGV0ZWN0cyBpdHMgb3B0aW9uYWwgbGlicmFyaWVzIGF0
IGJ1aWxkIHRpbWUgdGhyb3VnaAo+IHBrZy1jb25maWcgYW5kIGZpbmRfcGFja2FnZSgpLCB3aGlj
aCB3b3VsZCBtYWtlIHRoZSByZXN1bHRpbmcgYmluYXJ5Cj4gZGVwZW5kIG9uIHRoZSBidWlsZCBv
cmRlci4gVGhlcmVmb3JlLCBlYWNoIG9wdGlvbmFsIGxpYnJhcnkgaXMKPiBleHBsaWNpdGx5IGVu
YWJsZWQgd2hlbiB0aGUgY29ycmVzcG9uZGluZyBCdWlsZHJvb3QgcGFja2FnZSBpcwo+IHNlbGVj
dGVkLCBhbmQgZXhwbGljaXRseSBkaXNhYmxlZCBvdGhlcndpc2UuCj4KPiBTaWduZWQtb2ZmLWJ5
OiBKdW4gWWFuIDxqZXJyeXN0ZXZlMTEwMUBnbWFpbC5jb20+Cj4gLS0tCgpDaGFuZ2VzIHYxIC0+
IHYyOgogIC0gRXhwbGljaXRseSBlbmFibGUvZGlzYWJsZSBlYWNoIG9wdGlvbmFsIGxpYnJhcnku
CiAgLSBBZGQgYW4gdXBzdHJlYW0gcGF0Y2ggWzFdIGZpeGluZyB0aGUgYnVpbGQgYWdhaW5zdCBr
ZXJuZWwgaGVhZGVycwogICAgb2xkZXIgdGhhbiBMaW51eCA2LjYgKG5vdXZlYXUgY29kZSBndWFy
ZGVkIGJ5CiAgICAjaWZkZWYgTk9VVkVBVV9HRVRQQVJBTV9GQl9TSVpFKS4KICAtIExpbmsgdG8g
djE6Cmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9waXBlcm1haWwvYnVpbGRyb290LzIwMjYt
RGVjZW1iZXIvODE4NDEwLmh0bWwKClsxXSBodHRwczovL2dpdGh1Yi5jb20vZmFzdGZldGNoLWNs
aS9mYXN0ZmV0Y2gvcHVsbC8yODA0CgpSZWdhcmRzLApKdW4gWWFuCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVp
bGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4v
bGlzdGluZm8vYnVpbGRyb290Cg==
