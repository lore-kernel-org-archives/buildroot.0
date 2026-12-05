Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8D8606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 18:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=V7//nGOi;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=jITYCzbJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9EFD660640;
	Sat,  5 Dec 2026 18:27:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Haigx8VYhBFP; Sat,  5 Dec 2026 18:27:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6D40A60642
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796495224;
	b=JlJNtSQ0995ve+xOfZqXlmeoJCqNJ8nR5STJF6iuDMq0I83Vo90TweaT/B5oRYQxeBkZ
	 UOiJIaYFUnGTQNBoKJCquk4QxQGmTxkGeoeOhWC/2ioVLJqiKXku81If3XpehwcRQDZy+
	 kTIagZ6od0m8J/fDt1HUztkwteFF/MI6m8xgwSUr5eYSNJtSp+N7/xRaCMnZiXye1LyTM
	 ImxEhToHYBkdgPbmy8xpnoZOpdLogKfrux4KjcDAKU2/ZqtT6MVEE8jOj9V64OU2VgIgD
	 ASn00xwGkVZpo+l7iFM+RKLeSkYEPznHaeBiQ6zyf8GBk0SUhgldcHxBW0mitV3wbcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796495224;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pwC11rF7Cgl1xRKg/YRx5bVOOmmj64ncf9Tg46CXGag=;
	b=oVebtAg8cBPnTpvOCQEJbMpHCUlIjQDh/PfX/034EYARXYgxAGIzQ5PqesxVh5fP5Ppf
	 L/3OZYVPfn2i0C5jKT4PnYs2/sga1QQB/xwcdis2l8H7Z9XQ4Dv7Qz2itg3cuUyBSEc+d
	 56I6WXVTOLZDWFsC58cQEtp7TgsgLBeqz/wMsRZnJ+7v9/GZifPTiLXD81wZFvvu3He4i
	 8XQ+yF8wNwaN9a8vzydZEutOEuwkxGy1owkj9sM+I0kyC+x49UqRpSugvdrUTrgLHY5Qy
	 8BtAQJfzDnpTG9JCF6WR3GoetZp9Nmqa91Wao3KYL9tOtjee3otXcBkaSWNnJ2I/YpQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=jITYCzbJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796495224;
	bh=pwC11rF7Cgl1xRKg/YRx5bVOOmmj64ncf9Tg46CXGag=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=V7//nGOi8mZLjO9DfKbFIRjj+ZXt0XxiNUYpodF4fwBwB9uqwJCMdWc7fQne9PY7g
	 7/exCpAZuCvrLr9AbMrIYBDtaYR/2SjVQj5x68/tiqne5GSdiP0G/AJQp25xhmJcAa
	 PmcqZYOg/p45azrsMQ/6zoC7ITH3cssP956hl4dnN86G7R8E40RuHvv8gbAxVj93ef
	 K2MpW6MzEBbmXl8IXMky0KXtTNO0U/H0orwMQjVhwfwWRVnP8ZsvDgXLOBmSjcaiTm
	 yj9F26VuwjFad3ah7WY5BbZ7AbyvMgTvG+mkFM1OLvd7UG7fnX12Zi0eyE9zEncQau
	 JtVe+7I1wblHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6D40A60642;
	Sat,  5 Dec 2026 18:27:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D4C5325
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:27:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0320660642
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:27:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L9pFQpYqca30 for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 18:27:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7ECBF60640
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=jITYCzbJ
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7ECBF60640
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796495217;
 bh=6H3uZC6InaOoAKjf1Mb7dJ/q3ykRGM1Ec5Ag8Dnu5+k=;
 h=From:To:Subject:Date:From;
 b=jITYCzbJZpPo5TUHFn72PnoALTn/is77mG4uLxuvh5ePLjY4EtHCBzBCT/cFCEBsY
 eanUOA+6TYWl5m37oMQsOsoG1i4yLsKO6TBosnFAdW36yk1sM/SnmOiGO1M9rzOTec
 6tmm6RshVFSM5hCz89dGXIO1nyFDd9oFg6e3osJrJPW1sPXtHV9hLpzM+I5D652T2J
 L3UoQKNPhAjYWo85VkU9bQylLK2h7cCkYY3VWQ0EQjed/giNfr5oPZTqbbnOu3gKJ9
 mDQsJgqj5Fovybx3GKzhMATg77zp/2Qoql+QAQuIj5tKn6TloQYku7paYWRjo1Y51P
 AAjp5s53yphoA==
X-KAS-Sym: v3:f51bdf72230551df:gM0kw6hbiEaDxD+dVazrzDKulGbFXDox4xk0tQnwkaFEb
 cFVK3lDZIclZXF7VAXaA6DdVkATkjF3jI5ifUvN0MnCKwczKS2OxJJKSfnMDbsBt6Qy1U24oxaP
 Y0LT4OpMqFKdTFHXukh2drckH5tbA1H7HH53QArn+9LJwiIEYa0bSQGtpnVc71S6AMQI42D6XW3
 lvOte/G9LLQIFnYjykE8Xufgfii0qpy12Hc1BfdUvlGgKks4V63whiIITixYDSSXrKhGCtbvGwU
 gOkVL+InsDXAV8gxLLELDg2/qkxGzida51cRB9caNXNiDU/bYonm+AgADzUOSJVs4fel9Rrw==:
 uLgnxcfK4SAoPD5Kv8GSLlQuuShZTuK2908e5XyK8crPgcuS2t8kWouO3EJS60kDJPUGklYJmr2
 j2oQFe3s2Ya5+K59DRia5vdnYmfeCX5Mj1ZePwFGm1GTZeqNpeJ7N55YRmjlifldtG8zMzGuSDv
 DvYx4/MbP8HHu8a6quAH+S4Lo5eF/QsN1U37phITRYSQ2XDGXVtq90Ir5OFQRTi2tpZ3XUCxz9z
 Njw7M8E9EIXCCWdFAoEyCCMpFwBSOD3tDkhLlEv6yGb3EVfrhjLMKwpcadhYeDnxa9RnB1hyl7/
 kp9o2b8Wh84rCLXh1i2rO5uB/p5J+M1DWGSuMEyPsa4WHd694mekMN/Nc8iQS8rzv0BwnkGTOCh
 5Da7C6zSFFQCuhsHjclus1P6pyAHPKhZ28+MTAu3dDSmuA0gPlAvLBjmRmpmEIyoMrvfHb4mRC6
 UZ1uFz2pWG0aDS+QpWyEk7iMf9avcZcBlLaZR8ttK0NR6hI4Z7rbL67yc56OrUhlIJ+wbSVcax3
 ULP55jSG7P6iyWI4ryqjq6FR7Iq1ZsfoKld9wRv+H/Svb0llw==
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id DF4D2A4C5A31
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 19:26:56 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:45202)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZuTI-000000002PG-17eo
 for buildroot@buildroot.org; Sat, 05 Dec 2026 18:26:56 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  5 Dec 2026 19:26:54 +0100
Message-ID: <20261205182656.559500-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 1/3] package/xmrig: needs gcc >= 7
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QnVpbGRpbmcgZGVmY29uZmlnIGJvb3RsaW4tYWFyY2g2NC1nbGliYy1vbGQgd2hpY2ggdXNlcyBn
Y2MgNi4zLjAgaXMKYnJva2VuIGFzIGRldGVjdGVkIGJ5IHRoZSBHaXRsYWIgcGlwZWxpbmVzOgoK
SW4gZmlsZSBpbmNsdWRlZCBmcm9tIC9idWlsZHMvYmt1aGxzL2J1aWxkcm9vdC9ici10ZXN0LXBr
Zy9ib290bGluLWFhcmNoNjQtZ2xpYmMtb2xkL2J1aWxkL3htcmlnLTYuMjcuMC9zcmMvY3J5cHRv
L2dob3N0cmlkZXIvZ2hvc3RyaWRlci5jcHA6NTk6MDoKL2J1aWxkcy9ia3VobHMvYnVpbGRyb290
L2JyLXRlc3QtcGtnL2Jvb3RsaW4tYWFyY2g2NC1nbGliYy1vbGQvYnVpbGQveG1yaWctNi4yNy4w
L3NyYy9jcnlwdG8vZ2hvc3RyaWRlci8uLi8uLi9jcnlwdG8vY24vc3NlMm5lb24uaDoKIEluIGZ1
bmN0aW9uIOKAmHVpbnQ2NHgyX3QgX3NzZTJuZW9uX3ZtdWxsX3A2NCh1aW50NjR4MV90LCB1aW50
NjR4MV90KeKAmToKL2J1aWxkcy9ia3VobHMvYnVpbGRyb290L2JyLXRlc3QtcGtnL2Jvb3RsaW4t
YWFyY2g2NC1nbGliYy1vbGQvYnVpbGQveG1yaWctNi4yNy4wL3NyYy9jcnlwdG8vZ2hvc3RyaWRl
ci8uLi8uLi9jcnlwdG8vY24vc3NlMm5lb24uaDo4NTE6NTU6CiBlcnJvcjog4oCYdnJlaW50ZXJw
cmV0X3A2NF91NjTigJkgd2FzIG5vdCBkZWNsYXJlZCBpbiB0aGlzIHNjb3BlCiAgICAgcG9seTY0
X3QgYSA9IHZnZXRfbGFuZV9wNjQodnJlaW50ZXJwcmV0X3A2NF91NjQoX2EpLCAwKTsKCi9idWls
ZHMvYmt1aGxzL2J1aWxkcm9vdC9ici10ZXN0LXBrZy9ib290bGluLWFhcmNoNjQtZ2xpYmMtb2xk
L2J1aWxkL3htcmlnLTYuMjcuMC9zcmMvY3J5cHRvL2dob3N0cmlkZXIvLi4vLi4vY3J5cHRvL2Nu
L3NzZTJuZW9uLmg6ODUxOjU5OgogZXJyb3I6IOKAmHZnZXRfbGFuZV9wNjTigJkgd2FzIG5vdCBk
ZWNsYXJlZCBpbiB0aGlzIHNjb3BlCiAgICAgcG9seTY0X3QgYSA9IHZnZXRfbGFuZV9wNjQodnJl
aW50ZXJwcmV0X3A2NF91NjQoX2EpLCAwKTsKCi9idWlsZHMvYmt1aGxzL2J1aWxkcm9vdC9ici10
ZXN0LXBrZy9ib290bGluLWFhcmNoNjQtZ2xpYmMtb2xkL2J1aWxkL3htcmlnLTYuMjcuMC9zcmMv
Y3J5cHRvL2dob3N0cmlkZXIvLi4vLi4vY3J5cHRvL2NuL3NzZTJuZW9uLmg6ODU3OjUwOgogZXJy
b3I6IOKAmHZyZWludGVycHJldHFfdTY0X3AxMjjigJkgd2FzIG5vdCBkZWNsYXJlZCBpbiB0aGlz
IHNjb3BlCiAgICAgcmV0dXJuIHZyZWludGVycHJldHFfdTY0X3AxMjgodm11bGxfcDY0KGEsIGIp
KTsKCkRpc2FibGluZyBnaG9zdHJpZGVyIHN1cHBvcnQgd2lsbCBmaXggdGhlIHByb2JsZW0gYnV0
IHRoZSBidWlsZCB3aWxsCmZhaWwgd2l0aCByYW5kb214OgoKL2hvbWUvYmVybmQvYnVpbGRyb290
L291dHB1dC9idWlsZC94bXJpZy02LjI2LjAvc3JjL2NyeXB0by9yYW5kb214L2ludHJpbl9wb3J0
YWJsZS5oOgogSW4gZnVuY3Rpb24g4oCYcnhfdmVjX2YxMjggcnhfc3dhcF92ZWNfZjEyOChyeF92
ZWNfZjEyOCnigJk6Ci9ob21lL2Jlcm5kL2J1aWxkcm9vdC9vdXRwdXQvYnVpbGQveG1yaWctNi4y
Ni4wL3NyYy9jcnlwdG8vcmFuZG9teC9pbnRyaW5fcG9ydGFibGUuaDo0NDE6Mzk6CiBlcnJvcjog
4oCYdmNvcHlxX2xhbmVxX2Y2NOKAmSB3YXMgbm90IGRlY2xhcmVkIGluIHRoaXMgc2NvcGUKCkFs
bCB0aGUgbWlzc2luZyBmdW5jdGlvbnMgd2VyZSBhZGRlZCB0byBnY2MgaW4gdmVyc2lvbiA3LjEu
MDoKaHR0cHM6Ly9naXRodWIuY29tL2djYy1taXJyb3IvZ2NjL2NvbW1pdC8xNTliODcyNDUzNzg0
ODc1YzE4YzMwYmJiMGJiM2MyNTEyNjc5ZTYxCgpXaGlsZSBidWlsZGluZyB4bXJpZyB3aXRob3V0
IGdob3N0cmlkZXIgc3VwcG9ydCB3b3VsZCBub3QgYnJpbmcgc2VyaW91cwpsaW1pdGF0aW9ucyBh
IHhtcmlnIGJ1aWxkIHdpdGhvdXQgcmFuZG9teCwgdGhlIGFsZ29yaXRobSBvZiBtb25lcm8sbWFr
ZXMKbm8gc2Vuc2UuIFNvIHdlIHJhaXNlIHRoZSBtaW5pbXVtIGdjYyB2ZXJzaW9uIHRvIDcuCgpV
cHN0cmVhbSBhZGRlZCB0aGUgZmFpbGluZyBnaG9zdHJpZGVyIGNvZGUgaW4gdmVyc2lvbiA2LjE5
LjA6Cmh0dHBzOi8vZ2l0aHViLmNvbS94bXJpZy94bXJpZy9jb21taXQvZWViNDU5NTA2YzYyZTll
YzRjZWMyYWUyN2NiZTk4ZjMwMTlkNDk4Mgp3aGljaCB3YXMgYWRkZWQgdG8gYnVpbGRyb290IHdp
dGggY29tbWl0IDY3Y2VlZjhhZmZjYjAzMDBlZmNhYmFiODg2ZTk4MTlmNTYzNTFmZDYuCgpUaGUg
YWRkaXRpb24gb2YgdGhlIGZhaWxpbmcgcmFuZG9teCBjb2RlIHByZWRhdGVzIHRoZSBhZGRpdGlv
biBvZiB0aGUKeG1yaWcgcGFja2FnZSB0byBidWlsZHJvb3QuCgpTaWduZWQtb2ZmLWJ5OiBCZXJu
ZCBLdWhscyA8YmVybmRAa3VobHMubmV0PgotLS0KIHBhY2thZ2UveG1yaWcvQ29uZmlnLmluIHwg
NiArKystLS0KIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvcGFja2FnZS94bXJpZy9Db25maWcuaW4gYi9wYWNrYWdlL3htcmlnL0Nv
bmZpZy5pbgppbmRleCAyNzM2NzhhODhmLi4wMmQ1Yjc4NDc1IDEwMDY0NAotLS0gYS9wYWNrYWdl
L3htcmlnL0NvbmZpZy5pbgorKysgYi9wYWNrYWdlL3htcmlnL0NvbmZpZy5pbgpAQCAtMTcsNyAr
MTcsNyBAQCBjb25maWcgQlIyX1BBQ0tBR0VfWE1SSUcKIAkjIHhtcmlnIG5lZWRzIGZlbnYuaCB3
aGljaCBpcyBub3QgcHJvdmlkZWQgYnkgdWNsaWJjCiAJZGVwZW5kcyBvbiAhQlIyX1RPT0xDSEFJ
Tl9VU0VTX1VDTElCQwogCWRlcGVuZHMgb24gIUJSMl9TVEFUSUNfTElCUyAjIGxpYnV2Ci0JZGVw
ZW5kcyBvbiBCUjJfVE9PTENIQUlOX0dDQ19BVF9MRUFTVF80XzkgIyBsaWJ1dgorCWRlcGVuZHMg
b24gQlIyX1RPT0xDSEFJTl9HQ0NfQVRfTEVBU1RfNwogCWRlcGVuZHMgb24gQlIyX0lOU1RBTExf
TElCU1REQ1BQCiAJc2VsZWN0IEJSMl9QQUNLQUdFX0xJQlVWCiAJaGVscApAQCAtMjUsMTEgKzI1
LDExIEBAIGNvbmZpZyBCUjJfUEFDS0FHRV9YTVJJRwogCiAJICBodHRwczovL3htcmlnLmNvbQog
Ci1jb21tZW50ICJ4bXJpZyBuZWVkcyBhIGdsaWJjIG9yIG11c2wgdG9vbGNoYWluIHcvIE5QVEws
IGR5bmFtaWMgbGlicmFyeSwgQysrLCBnY2MgPj0gNC45IgorY29tbWVudCAieG1yaWcgbmVlZHMg
YSBnbGliYyBvciBtdXNsIHRvb2xjaGFpbiB3LyBOUFRMLCBkeW5hbWljIGxpYnJhcnksIEMrKywg
Z2NjID49IDciCiAJZGVwZW5kcyBvbiBCUjJfUEFDS0FHRV9YTVJJR19BUkNIX1NVUFBPUlRTCiAJ
ZGVwZW5kcyBvbiBCUjJfVVNFX01NVQogCWRlcGVuZHMgb24gQlIyX1RPT0xDSEFJTl9IQVNfU1lO
Q180CiAJZGVwZW5kcyBvbiAhQlIyX1RPT0xDSEFJTl9IQVNfVEhSRUFEU19OUFRMIHx8IFwKIAkJ
QlIyX1RPT0xDSEFJTl9VU0VTX1VDTElCQyB8fCBCUjJfU1RBVElDX0xJQlMgfHwgXAogCQkhQlIy
X0lOU1RBTExfTElCU1REQ1BQIHx8IFwKLQkJIUJSMl9UT09MQ0hBSU5fR0NDX0FUX0xFQVNUXzRf
OQorCQkhQlIyX1RPT0xDSEFJTl9HQ0NfQVRfTEVBU1RfNwotLSAKMi41My4wCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBs
aXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
