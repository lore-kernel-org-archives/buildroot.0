Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EEE606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 09:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HkpwasBG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBhhyDDX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C139E60866;
	Thu, 10 Dec 2026 09:34:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EQ2cTK6Wk7PX; Thu, 10 Dec 2026 09:34:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8E50460809
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796895297;
	b=EQRCEKiWV1VUtehW2Nh7qygZpTW1Xm3L1w3X41wmdLqRSEO/oSLcOLyaCLDNiPkB+5yW
	 RdSWXWvjF0zawHLieyTpaoe87Qu4DbwMbXJQzZqaI0uApb9/GhcgrFoTECi3jj89grKkW
	 Hu8MAo0gS2lDMeXXMPTL2bkzFfVh5AV6TK0mXY+7LHFUK9A0XbjIzY2rher6PA7fK0TcF
	 TfoLMbJ6ps2As8pHNf2RcdwldpU6ZWJG+WgGJy7XBvy1Ybyhc/kbEehdB36UvU652zwa/
	 eR2O5y3dNkSB4NgypE3HEp1TUiiMncZKZWAhqm5T1WOq/nIjcMECkTIwhvOL82IIfjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895297;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5PaeWrWZ6CYQo0QXvxm1pK1aRC2w8szHftRQwGjuwew=;
	b=JWtTsojUI82ZErrfc2TY8UzJV8xt8Lf5lCChph8wseATZpLHatkRGnTRGAzhHml96qqH
	 radAqU+j2zxSBs8QsDHrBtcl5mC2P+4u8PKE2WYHun07e4Ia23wNAUOUJW2UHeMoYQnN9
	 6gp7uKFU3p+A/BjRIYIbQ0Sfry+aUIalufVlOvDm2j6l3dDs4OgB68+WbYZd//NHLS/AN
	 PwHdocBWZWHVRqcSPSlo611sFEEt5ZvqUwKS3+6YsyGqgZk755aTPXVWWLb7HHCP1/E94
	 9z7DbyJ1TMexDnDb4mjw+61auS0tcAy3xS3skIJhITtRA7RFNOsXFyS5QBuvlATC6Ew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796895297;
	bh=5PaeWrWZ6CYQo0QXvxm1pK1aRC2w8szHftRQwGjuwew=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=HkpwasBGijTknLfsE4gmxVKRdfvxvopHPNQvy59Iukt0+cEfQOhttZ8ZV0jwfd5mK
	 qE4YGcD91nJOhIE9M8P/IKn/Pn06PkHerCEToTBuwjyEnvqoQdh//Ab3zhrnPi70z/
	 YqUO8K2dLpKQ9xhsaAp8UbQTkG8CDPTEMKu4JkpX5UYdb3uIBMEVbWuZCFX4+ZFGf3
	 64TIkBmJGuKbh8JiCU63BiLtUzMxTb1I6/D3E+saBnfj9AicMrKD17H0yzIwCQGkgt
	 lUhi74nsGupVmaLn6NziIjInc7NC3UqKRc0dxCqddIz6T0E738JC4s9YFP7lm3e/3o
	 4Tj2dqdFbOnUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E50460809;
	Thu, 10 Dec 2026 09:34:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DA98236A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D7B1481F60
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CM8_KMSCWARI for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 09:34:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BEAB481EF5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=lBhhyDDX
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BEAB481EF5
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 09:34:54 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bc1e2f1123so3921325e9.3
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 01:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796895292; x=1797500092; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=f4ATXICirqQ5KZJFnF07c82MUq66/2MN5Ki9+6LQkhc=;
 b=lBhhyDDXlLxXJViHdbSpXo0X6eB7cwgjoincT867xhiVucd7WE+CbCCliVpQlR+OCp
 r7SiJPtTBPy24QpRaAHex/Vymqk/+t7v1TlW6v9poOhT5+Ntti25YamIgZyj9zQaWLRO
 RVDYy0y5iXRovs1z8FsWIzAQplzCiw1fphHdmhyHkkrvtURDDps8PExzaZPwsfVfv8io
 8MVsbVJDJRvq2qpn4Uyb83wNNR6494B1P0UcTll3KZcbmqXPcHy1y0Zskcxpybu4JIU1
 H+gAEfPPEimb7Yh7PEQqRx81Xzb/5aAGCOvr0ZU2t+G1CWeklwExm/+htADHhp4SsjiM
 fADA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796895292; x=1797500092;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f4ATXICirqQ5KZJFnF07c82MUq66/2MN5Ki9+6LQkhc=;
 b=DQI8BG2RrBkQEcHRaOJ74k+J0dvgj1w8pme/izw8u1Ujp19yRTe9YR+9lsuGHMJ89t
 RPJ9Lf/s/L9JHxwVF6xisALUwlNZJSPJ4XBL6YIH2Q5ZbA+Gk2bOldV/NVrU6a96H7LE
 e4A2IFUvB5Ie7YU+wlZxTQzq6MnfTq3+b+9EBdd4WkLw42UCejHHuzvIl0wxQOun0sV3
 HYTTO2evN1gxsRjOiMHZWXjVQOVkEd/rocOm7HM1KjLy1Bf/uXbIKG0zC3xO0JEMJ922
 JUsip9ZsrVMGTN+5BAtOyFHN47hvTCbF43l5domIITKYd8MCdd5ML7gFS3ijl/tYm4ik
 0FlA==
X-Gm-Message-State: APuU4Z/gw9wh7XkVeNbznRzuwuGALQ3LgJHY0SnGp2V0fr6wNscWEo/Q
 X6hFsYBt3AhioxV0+qf5TD2Q6lLPlkXqL8fUCoOIUtRU0Jxb7G1Zk7trsoqpJQ==
X-Gm-Gg: AZFdTZfeouXe+p7m9fXRNVhr2hqF1fxeBtuVfe6n+vSddG27j1Ur4RNC71bDw+OZgqK
 yEqw1g6edgvGimrzSOOhzydOLnnE/GtysO2/CtZOKFqcWjJkmgJhCI3hSivd607aSSAxYj69x3i
 RsBDhDD1CCV9JAsYRj/Mg2vBaXxZbPX/TymsMuc1TfypVTt0gAzAfYLT2rZ5+5S6xQYL5nn7XB4
 aq86plQExwOL5BAGPxzNbZPBtq5J4jkfD76xko/Tz0a7wHD74DuJpQ3uPByFM1Z+wxRPx11LAee
 OoRIonC3QeicNTx7A3FqExl/YSR379zVRYnqYN6TY5M4WiLU9rq9ysmgIq0HbiQnj9wxGH1Be1O
 G+FBF2ceHFsbt6gtxRzdl0prFUVQzRUCXuRtWHb8+V2Dv3etFLMsLanSQO++vwRGahre8WMYDqe
 eKRRAws2PpuB3VLaXgA6ZVY+u7fjS5xCkL8WQmlNoOqNMT6eU1VzyUUDNPDJ0c7esHHiowwVSxM
 iwc1+6yvY2UzfCerank3Rojr39wehhKNYUA7bJWpyl9Esh4mMGrlGO3Xd+UtRqtN8Ruw07FYgOM
 UKsu5x1ixDpKkVn5XIfyue5NcUvbTS3J4wvy0jz6ogktjS3Y7DyOkoKwanHwUlkGOn3AKaEHP03
 Gp5ejQBQi
X-Received: by 2002:a05:600c:83c7:b0:4bc:1ec2:10a3 with SMTP id
 5b1f17b1804b1-4bc1ec21176mr14606785e9.14.1796895292161; 
 Thu, 10 Dec 2026 01:34:52 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d4c7fsm47315005e9.12.2026.12.10.01.34.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:34:51 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Thu, 10 Dec 2026 10:34:35 +0100
Message-ID: <20261210093442.2993-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 0/6] Lua 5.5
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This serie adds the support of Lua 5.5 (with the version 5.5.1),
and removes Lua 5.3 (2015 - 2020)

Luarocks 3.13.0 is the only version which supports Lua 5.5

At this time, most of softwares designed for 5.3 & 5.4 have been updated with a 5.5 support.
lua-bit32 & lua-lunix need an additional patch.
civetweb with 5.5 is mainstream, but not yet released.

note: Lua 5.4 stay the default version

Francois Perrad (6):
  package/luarocks: bump to version 3.13.0
  package/lua-bit32: add support for Lua 5.5
  package/lua-lunix: add support for Lua 5.5
  package/civetweb: bump to version
    3309a6cac05335aa4371a0c3750b42fbe05d3cb4
  package/lua: remove Lua 5.3
  package/lua: add Lua 5.5

 Config.in.legacy                              |  9 +++
 ...kefile.in-lua-fix-build-with-Lua-5.1.patch | 44 ---------------
 ...w-in-directory-URI-slash-redirection.patch | 56 -------------------
 package/civetweb/Config.in                    |  2 +-
 package/civetweb/civetweb.hash                |  4 +-
 package/civetweb/civetweb.mk                  |  9 ++-
 package/domoticz/Config.in                    |  6 +-
 package/haproxy/haproxy.mk                    |  2 +-
 package/libinput/libinput.mk                  |  2 +-
 .../0001-allows-compat53-with-Lua-5.5.patch   | 31 ++++++++++
 .../lua-conciseserialization.mk               |  2 +-
 package/lua-flu/Config.in                     |  6 +-
 package/lua-lgdbm/Config.in                   |  6 +-
 .../0003-fixes-compilation-with-Lua-5.5.patch | 32 +++++++++++
 package/lua-messagepack/lua-messagepack.mk    |  2 +-
 package/lua-mqtt/Config.in                    |  6 +-
 package/lua-sdl2/Config.in                    |  6 +-
 package/lua-sdl2/lua-sdl2.mk                  |  2 -
 package/lua/5.3.6/0003-linenoise.patch        | 23 --------
 package/lua/5.3.6/lua.hash                    |  6 --
 .../lua/{5.3.6 => 5.5.1}/0001-root-path.patch |  8 +--
 .../0002-shared-libs-for-lua.patch            | 16 +++---
 package/lua/5.5.1/0003-linenoise.patch        | 24 ++++++++
 package/lua/5.5.1/lua.hash                    |  5 ++
 package/lua/Config.in                         | 13 +++--
 package/lua/lua.mk                            | 17 +++---
 package/luainterpreter/Config.in              |  6 +-
 package/luarocks/buildroot.lua                |  2 +-
 package/luarocks/luarocks.hash                |  2 +-
 package/luarocks/luarocks.mk                  |  2 +-
 package/pkg-luarocks.mk                       |  8 +--
 package/weston/Config.in                      |  4 +-
 package/wireplumber/Config.in                 |  6 +-
 package/wireshark/wireshark.mk                |  2 +-
 .../testing/tests/package/test_lua_sdl2.py    |  2 +-
 35 files changed, 170 insertions(+), 203 deletions(-)
 delete mode 100644 package/civetweb/0001-resources-Makefile.in-lua-fix-build-with-Lua-5.1.patch
 delete mode 100644 package/civetweb/0002-Fix-heap-overflow-in-directory-URI-slash-redirection.patch
 create mode 100644 package/lua-bit32/0001-allows-compat53-with-Lua-5.5.patch
 create mode 100644 package/lua-lunix/0003-fixes-compilation-with-Lua-5.5.patch
 delete mode 100644 package/lua/5.3.6/0003-linenoise.patch
 delete mode 100644 package/lua/5.3.6/lua.hash
 rename package/lua/{5.3.6 => 5.5.1}/0001-root-path.patch (89%)
 rename package/lua/{5.3.6 => 5.5.1}/0002-shared-libs-for-lua.patch (82%)
 create mode 100644 package/lua/5.5.1/0003-linenoise.patch
 create mode 100644 package/lua/5.5.1/lua.hash

-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
