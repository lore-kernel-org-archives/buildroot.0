Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19E6606A33A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 12:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hne/l/Xi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivKCchiq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8ED0160AB3;
	Fri, 11 Dec 2026 12:38:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OVd190YhIgFS; Fri, 11 Dec 2026 12:38:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6C1A660A87
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796992689;
	b=IAYQXp6+AFrefX3sVZ2ORjj62a2dNa7CfMIMnwjCk33Hmax+Rys4doD9cZfOVGvYpks2
	 ssRcJXNyeFwLsH0I5MFTIRCf6WpOa1iCNY3zt0RjfMwl43LifGbeqb2sfSaxmaJV71zbJ
	 BpxdUY0p5vRIq76iPwNZAKzZpAr7KwtdHZphnUgqBfTXuynFy7JUlw/mV29TQcP6btoiE
	 GDFoO4x+eM1Deuaqvf94dXULu36VkCo1wXrghfV/XEYifHelYya2mHMuEjECpAV+lG9C6
	 OH2v69IN87ef/AxEYkYTlNRGFw8NUpLUtbkH1EXv2+3+jmZSVrJmr5wuh6DO46cbNeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796992689;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=eGUtFu8XRwwaUciNZA5DmdK+kN1GivghtZJq/GUId6A=;
	b=pZxDW4OPfg5xcp62iUBE23k1esZvRgoIraOC7sStCO0tki4o9pIliTiSIYrocaCReLlS
	 ZHDCzMK/sd3MwYf5RPtHrvR3m9F6QBeWSaO0rQRrIP1WUg9AI3NgBm8ielad6BbGdubUq
	 EYNFwuM+5W+WvN2c+D04Fe7aWuHAI/NhqKOuQQozAuA3BOJIZODaFqjo8JjNucGmmIeAO
	 1qx66emZKcMD/nN5G9pTUhKCIvwX5SzLmV9Hu165b+rUblyhqLbvAW4bpUscPBjXaLIY6
	 5udwiSbd+j/luDThZW+HmeozUBMaV5zwkejXK3CwiW2sKvGbF4obm8GTRkDxuh60mRg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796992689;
	bh=eGUtFu8XRwwaUciNZA5DmdK+kN1GivghtZJq/GUId6A=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hne/l/XiiB/zgYi99izevq1vHgCxYGHna3aIHdfoySDGdlLJe0PkXSOq/9j/lLunH
	 K0tn4G9FseLoX+uelAkuMjcBz11oFiTspIorRbz6ENZTGi/yfCf5PVeBAmBLTezLU3
	 zBP9vkATY1omuG8Ifr9oCKfiMRAyXz50v6MMXDHa7gHp/NN2B1VWw2Z28yra0qwYP2
	 NCv14i+aiRjl0aV6JpUXBQhbtewfhhj2db1DseBmK6YC30ZFnmgA/7q/JNKrnh2vEW
	 yluwqiWKcx132H2UVdOeEoaY4tTfpBycNZzMnWOaBNwdz9k8hkARURDzDkK1b1Auqj
	 zFw/9BCvDfUuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C1A660A87;
	Fri, 11 Dec 2026 12:38:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 00048111
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:38:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DA67A80E0A
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:38:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wbGwIxdio7da for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 12:38:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E5ADC80DE9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ivKCchiq
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E5ADC80DE9
 for <buildroot@busybox.net>; Fri, 11 Dec 2026 12:38:04 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so603942f8f.3
 for <buildroot@busybox.net>; Fri, 11 Dec 2026 04:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796992682; x=1797597482; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VoZ3y7iY0kCNnaCRBiOo+j6Uulpv4a7uhodp/g7gocE=;
 b=ivKCchiqVVjnLHl6QoOYudr/swHqqEd+/c5vvhrGOPhkABKuBcIJlIe+0o7O6tZCZk
 q7Ca/PF/JPiTo0dXB+/ZsK+xgVnh+RQcHngepS3n78qv/gnteeNFNa7rCdNuIk4Nr+6h
 UXuF9IW7WIp/Ljo+Iz7y5oFHOMdLeEEQlN0Mva1RKJE17JSc1Tl6z4Paj8JLjwjakh1q
 39Z2w+A9ayy5LNqksimIgj9VvlTAy4woV1+ErW1qauC0gXgyye14OMCu/OfRFPy+rW+r
 A0AbmRhthcDWrQicCzRIev31gOmksRT4BbzMmNppnWjSgnBOCdTTFFXK7xemWKNjxad2
 avuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796992682; x=1797597482;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VoZ3y7iY0kCNnaCRBiOo+j6Uulpv4a7uhodp/g7gocE=;
 b=zjf2B4nvHnKDTRYe5Y0AnzcBe8OgG9eE1126WkjSlKiP1LW74BSlEkW9JjfqiFtEtE
 oT/Rcoe+QQ2aw8Az8NTZW+dWrL2rjOPneL8e9i42HMlOzfzj93tP06lM/OznDbUGQOWp
 v1hSFk+A0rGuQzwRvS93DPMInT9ojKbu2aqv2fA6rKbyGewgudPfdtArkmvJPbF1jgjh
 rlvQZySKPu6fD3t0jztTpVqeWqvsgbNSSXGPQ1WB7m5xVjKrHtshUattLXUu6AJZPpPa
 cDw2Br0iDTE+MhLMTWzUWr/A4oDVV4ZD5/2VYvEfBZGlOaFvWA4OVaaRxjuvFuB+tJ2r
 fO6A==
X-Gm-Message-State: APuU4Z8VctMdSWd3zVPpo+H7PPP5vBD3QK6K60gxglCPK8vJCxMXKOlw
 sJc0PpgNxkfS9MrUbi5yNQGzXLH66d4pgqok8eVepmlDcqT+DUtH/QovCzv0mQ==
X-Gm-Gg: AZFdTZfQ+DpaWHJW3XBXuF8Ci0zqB8HYKT6VHhMIMiDfcj0hyJVJwt85mFiYfcadsZk
 v/J9MSx7nEyVB0d7RA1JFe2O7wp9KHxhEJdz1sK9VQsx3AJek7aq9po1xWFiHrNPplG9f0mXpVf
 tC8rPKErccDWp6lcS7yuLv/0g1iQENhjoUIMwLjSj3wy5kC5TDCoPCuzDV7IvWB5HjmdCBCTpFC
 kZPN838CZtCSqr3/BOxbH30vmZtTj82hitMs1bjBWVn8ENTZYR+oHBZ5bY/Zk37vSX4j+pbKSzd
 Jq/g3gy6VyTxhmey5W9oJWieMG9L2S6gJE787OAEpZhBKK1HM3/C+AAseaBuBTQ2G50059lV9Ks
 MdVaEtMtHd5Ie26yVv6E+XK047AxGBhoWt9n7QJz2w0aYcsfCzwGQUkrrjm5OMQRvAzuexCDmB9
 7aYJK7zF+fgBXLIwG2FE/lBjrQ9C6jBS7uKZjh3vZileBMR72bk//rJG03iDxtdZrcLK3aJwU1z
 OydCK9OYZbdF+1HNU9BJk1rxQXRaDUmUxljRfmyIB46BKa+tmmaf7eyNb78Fvwr/i0Ri/RMSSeT
 t4XBVmVGPivO3FU1m2STfbA3spijH44gPYxa7EJf6IiaHATbAuUVWRU41GBogOxjydEx3mJZ+Fo
 EyajF/h5Y/c554NayodwYd2qE/QcVbg==
X-Received: by 2002:a05:600c:3554:b0:4a6:eca1:7d5c with SMTP id
 5b1f17b1804b1-4bc27a40cd2mr48920655e9.32.1796992682361; 
 Fri, 11 Dec 2026 04:38:02 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b3450sm5708863f8f.12.2026.12.11.04.38.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:38:02 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Fri, 11 Dec 2026 13:37:53 +0100
Message-ID: <20261211123759.15815-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 0/6]Lua 5.5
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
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

v1 -> v2
lua-bit32: rename patch & add missing upstream tag

Francois Perrad (6):
  package/luarocks: bump to version 3.13.0
  package/lua-bit32: add support for Lua 5.5
  package/lua-lunix: add support for Lua 5.5
  package/civetweb: bump to version
    3309a6cac05335aa4371a0c3750b42fbe05d3cb4
  package/lua: remove Lua 5.3
  package/lua: add Lua 5.5

 Config.in.legacy                              |  9 +++
 ...kefile.in-lua-fix-build-with-Lua-5.1.patch | 44 --------------
 ...w-in-directory-URI-slash-redirection.patch | 56 ------------------
 package/civetweb/Config.in                    |  2 +-
 package/civetweb/civetweb.hash                |  4 +-
 package/civetweb/civetweb.mk                  |  9 ++-
 package/domoticz/Config.in                    |  6 +-
 package/haproxy/haproxy.mk                    |  2 +-
 package/libinput/libinput.mk                  |  2 +-
 ...01-Update-version-checks-for-Lua-5.5.patch | 57 +++++++++++++++++++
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
 35 files changed, 196 insertions(+), 203 deletions(-)
 delete mode 100644 package/civetweb/0001-resources-Makefile.in-lua-fix-build-with-Lua-5.1.patch
 delete mode 100644 package/civetweb/0002-Fix-heap-overflow-in-directory-URI-slash-redirection.patch
 create mode 100644 package/lua-bit32/0001-Update-version-checks-for-Lua-5.5.patch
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
